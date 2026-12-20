`ifndef IPCEI_DSP48E1_SEQ_ITEM_SV
`define IPCEI_DSP48E1_SEQ_ITEM_SV

class ipcei_dsp48e1_seq_item extends uvm_sequence_item;

//PRINCIPAL INPUTS
rand logic [29:0] A;
rand logic [17:0] B;
rand logic [47:0] C;
rand logic [24:0] D;

//types
rand dsp48e1_opmode_x OPMODE_X;
rand dsp48e1_opmode_y OPMODE_Y;
rand dsp48e1_opmode_z OPMODE_Z;
rand dsp48e1_alumode ALUMODE;

//other inputs
rand logic CARRYIN;
rand logic [2:0] CARRYINSEL;
rand logic [4:0] INMODE;

//outputs
logic [29:0] ACOUT;
logic [17:0] BCOUT;
logic [47:0] PCOUT;
logic [47:0] P;
logic [3:0] CARRYOUT;
logic PATTERNDETECT;
logic PATTERNBDETECT;
logic OVERFLOW;
logic UNDERFLOW;

//reset signals
rand logic rst_all;

//clock enable signals
rand logic ce_all;


// Enforce linear solve order to prevent Vivado XSIM cyclic constraint solver hangs
constraint solve_order_c {
    solve ALUMODE  before OPMODE_Z;
    solve OPMODE_Z before OPMODE_X;
    solve OPMODE_X before OPMODE_Y;
}

// Exclude cascade selections (and MACC_EXTEND which requires cascade carry 3'b010) in single-slice mode
constraint single_slice_c {
    !(OPMODE_Z   inside {OP_Z_PCIN, OP_Z_PCIN_SHIFT17, OP_Z_P_MACC_EXT});
    !(CARRYINSEL inside {3'b001, 3'b010, 3'b011});
}

// Valid OPMODE and ALUMODE combinations per UG479 Tables 2-7..2-10 & 2-13 (without enum bit-slicing)
constraint opmode_alumode_valid_c {
    if (!(ALUMODE inside {ALU_ADD, ALU_NOTZ_ADD, ALU_NOT_ADD, ALU_SUB})) {
        // Logic unit modes: multiplier M is disallowed, OPMODE_Y restricted to ZERO or ONES
        OPMODE_X != OP_X_M;
        OPMODE_Y inside {OP_Y_ZERO, OP_Y_ONES};
    } else {
        // Arithmetic modes: multiplier product M must be selected on both X and Y simultaneously
        if (OPMODE_X == OP_X_M) {
            OPMODE_Y == OP_Y_M;
        } else {
            OPMODE_Y != OP_Y_M;
        }
    }
}

// Default control signals (soft so directed sequences can override them)
constraint default_ctrl_c {
    soft rst_all    == 1'b0;
    soft ce_all     == 1'b1;
    soft CARRYINSEL == 3'b000; // Use CARRYIN pin by default so all OPMODE combinations pass DRC
}

// Pre-adder / D-port disabled when USE_DPORT = "FALSE"
constraint dport_disabled_c {
    INMODE[3:2] == 2'b00;
    INMODE[0]   == 1'b0;
    INMODE[4]   == 1'b0;
}

`uvm_object_utils(ipcei_dsp48e1_seq_item)

function new(string name = "");
    super.new(name);
endfunction

virtual function string convert2string();

string result = super.convert2string();

result = $sformatf("rst=%0b ce=%0b | OP={%s,%s,%s} ALU=%s INMODE=%05b | A=%0h B=%0h C=%0h D=%0h | P=%0h COUT=%0h",
                         rst_all, ce_all,
                         OPMODE_Z.name(), OPMODE_Y.name(), OPMODE_X.name(),
                         ALUMODE.name(), INMODE,
                         A, B, C, D, P, CARRYOUT);
return result;
endfunction

endclass


`endif