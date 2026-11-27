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


//constraints for opmode tables 2-7 -> 2-10
constraint opmode_xy_mult_c {    //both OPMODE_X and OPMODE_Y need to be set to MULT at the same time table 2-7
    //(OPMODE_X == OP_X_M ) <-> (OPMODE_Y == OP_Y_M);   //Vivado does not support <-> operator
    (OPMODE_X == OP_X_M) -> (OPMODE_Y == OP_Y_M);
    (OPMODE_Y == OP_Y_M) -> (OPMODE_X == OP_X_M);
}

constraint opmode_xy_P{
    (OPMODE_Z ==OP_Z_P_MACC_EXT)->(OPMODE_Y == OP_Y_ONES && OPMODE_X == OP_X_ZERO);
}

constraint opmode_z_c_legal{
    OPMODE_Z != 3'b111;  //ilegal value for OPMODE_Z
}
constraint logic_unit_opmode_c {
        (ALUMODE[3:2] inside {2'b01, 2'b11}) -> (OPMODE_Y inside {OP_Y_ZERO, OP_Y_ONES});
    }

//constraints for ALUMODE table 2-10 
constraint alumode_legal{
    ALUMODE[3:2] !=2'b10;
}

//default values for control signals
constraint default_ctrl_c { 
    soft rst_all == 1'b0;
    soft ce_all  == 1'b1;
}

//constraints for single-slice
    constraint single_slice_c {
        !(OPMODE_Z   inside {OP_Z_PCIN, OP_Z_PCIN_SHIFT17});
        !(CARRYINSEL inside {3'b001, 3'b010, 3'b011});
    }

    constraint dport_disabled_c {
        INMODE[3:2] == 2'b00;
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