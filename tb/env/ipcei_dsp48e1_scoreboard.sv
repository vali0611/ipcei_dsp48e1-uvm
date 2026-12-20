`ifndef IPCEI_DSP48E1_SCOREBOARD_SV
`define IPCEI_DSP48E1_SCOREBOARD_SV

class ipcei_dsp48e1_scoreboard extends uvm_scoreboard;

uvm_analysis_imp#(ipcei_dsp48e1_seq_item, ipcei_dsp48e1_scoreboard) analysis_export;
bit [29:0] reg_A;
bit [17:0] reg_B;
bit [47:0] reg_C;
bit [24:0] reg_D;
bit [1:0] reg_OPMODE_X;
bit [1:0] reg_OPMODE_Y;
bit [2:0] reg_OPMODE_Z;
bit [3:0] reg_ALUMODE;
bit reg_CARRYIN;
bit [4:0] reg_INMODE;
bit [2:0] reg_CARRYINSEL;
bit [42:0] reg_M;
bit [47:0] reg_P;
bit [47:0] next_P;
bit [42:0] next_M;
bit [47:0] mux_X, mux_Y, mux_Z;
bit [47:0] expected_q[$];
bit [47:0] actual_q[$];

`uvm_component_utils(ipcei_dsp48e1_scoreboard)

function new (string name = "", uvm_component parent);
super.new(name, parent);
analysis_export = new("analysis_export", this);
endfunction

virtual function void write(ipcei_dsp48e1_seq_item item);

// opmode_x mux
if(reg_OPMODE_Y == 2'b01 && reg_OPMODE_X == 2'b01)begin
    mux_X = {{5{reg_M[42]}}, reg_M};
end
else if(reg_OPMODE_X == 2'b00)begin
    mux_X = 0;
end
else if(reg_OPMODE_X == 2'b10)begin
    mux_X = reg_P;
end
else if(reg_OPMODE_X == 2'b11)begin
    mux_X = {reg_A, reg_B};
end

//opmode_y mux
if(reg_OPMODE_Y == 2'b00)begin
    mux_Y = 0;
end
else if(reg_OPMODE_Y == 2'b01 && reg_OPMODE_X == 2'b01)begin
    mux_Y = 48'd0;
end
else if(reg_OPMODE_Y == 2'b10)begin
    mux_Y = '1;
end
else if(reg_OPMODE_Y == 2'b11)begin
    mux_Y = reg_C;
end

//opmode_Z mux
if(reg_OPMODE_Z == 3'b000)begin
    mux_Z = 0;
end
else if(reg_OPMODE_Z == 3'b001) begin
    mux_Z = 48'd0;
end
else if(reg_OPMODE_Z == 3'b010) begin
    mux_Z = reg_P;
end
else if(reg_OPMODE_Z == 3'b011) begin
    mux_Z = reg_C;
end
else if(reg_OPMODE_Z == 3'b100 && reg_OPMODE_Y == 2'b10 && reg_OPMODE_X == 2'b00) begin
    mux_Z = reg_P;
end
else if(reg_OPMODE_Z == 3'b101) begin
    mux_Z = 48'd0;
end
else if(reg_OPMODE_Z == 3'b110) begin
    mux_Z = {{17{reg_P[47]}}, reg_P[47:17]};
end
else if(reg_OPMODE_Z == 3'b111) begin
`uvm_error("SCD", "ILEGAL SELECTION FOR OPMODE_Z");
end

//ALUMODE 
if(reg_ALUMODE == 4'b0000)begin
    next_P = (mux_Z + mux_Y + mux_X+ reg_CARRYIN);
end
else if(reg_ALUMODE == 4'b0011)begin
    next_P = mux_Z-(mux_X + mux_Y + reg_CARRYIN);
end
else if(reg_ALUMODE == 4'b0001)begin
    next_P = ~mux_Z + mux_X + mux_Y + reg_CARRYIN;
end
else if(reg_ALUMODE == 4'b0010)begin
    next_P = ~(mux_Z + mux_X + mux_Y + reg_CARRYIN);
end
// ALUMODE logic operations (UG479 Table 2-13)
else if(reg_ALUMODE == 4'b0100)begin
    if(reg_OPMODE_Y == 2'b00)begin
        next_P = mux_X ^ mux_Z;          
    end
    else if(reg_OPMODE_Y == 2'b10)begin
        next_P = ~(mux_X ^ mux_Z);       
    end
end
else if(reg_ALUMODE == 4'b0101)begin
    if(reg_OPMODE_Y == 2'b00)begin
        next_P = ~(mux_X ^ mux_Z);       
    end
    else if(reg_OPMODE_Y == 2'b10)begin
        next_P = mux_X ^ mux_Z;          
    end
end
else if(reg_ALUMODE == 4'b0110)begin
    if(reg_OPMODE_Y == 2'b00)begin
        next_P = ~(mux_X ^ mux_Z);       
    end
    else if(reg_OPMODE_Y == 2'b10)begin
        next_P = mux_X ^ mux_Z;          
    end
end
else if(reg_ALUMODE == 4'b0111)begin
    if(reg_OPMODE_Y == 2'b00)begin
        next_P = mux_X ^ mux_Z;          
    end
    else if(reg_OPMODE_Y == 2'b10)begin
        next_P = ~(mux_X ^ mux_Z);       
    end
end
else if(reg_ALUMODE == 4'b1100)begin
    if(reg_OPMODE_Y == 2'b00)begin
        next_P = mux_X & mux_Z;          
    end
    else if(reg_OPMODE_Y == 2'b10)begin
        next_P = mux_X | mux_Z;          
    end
end
else if(reg_ALUMODE == 4'b1101)begin
    if(reg_OPMODE_Y == 2'b00)begin
        next_P = mux_X & (~mux_Z);       
    end
    else if(reg_OPMODE_Y == 2'b10)begin
        next_P = mux_X | (~mux_Z);       
    end
end
else if(reg_ALUMODE == 4'b1110)begin
    if(reg_OPMODE_Y == 2'b00)begin
        next_P = ~(mux_X & mux_Z);       
    end
    else if(reg_OPMODE_Y == 2'b10)begin
        next_P = ~(mux_X | mux_Z);       
    end
end
else if(reg_ALUMODE == 4'b1111)begin
    if(reg_OPMODE_Y == 2'b00)begin
        next_P = (~mux_X) | mux_Z;       
    end
    else if(reg_OPMODE_Y == 2'b10)begin
        next_P = (~mux_X) & mux_Z;       
    end
end
else begin
    `uvm_error("SCB", "ILLEGAL SELECTION FOR ALUMODE")
end
//Multiplier logic
if (reg_INMODE[1] == 1'b0) begin
    next_M = $signed(reg_A[24:0]) * $signed(reg_B); // cazul normal: 25 biti x 18 biti
end
else begin
    next_M = 43'd0; // INMODE[1] == 1 forteaza A pe 0 in multiplicator
end

expected_q.push_back(reg_P);
actual_q.push_back(item.P);

if (item.rst_all == 1'b1) begin
    reg_A = '0; reg_B = '0; reg_C = '0; reg_D = '0;
    reg_OPMODE_X = '0; reg_OPMODE_Y = '0; reg_OPMODE_Z = '0;
    reg_ALUMODE = '0; reg_CARRYIN = '0; reg_CARRYINSEL = '0; reg_INMODE = '0;
    reg_M = '0; reg_P = '0;
end
else if (item.ce_all == 1'b1) begin
    reg_P          = next_P;
    reg_M          = next_M;
    reg_A          = item.A;
    reg_B          = item.B;
    reg_C          = item.C;
    reg_D          = item.D;
    reg_OPMODE_X   = item.OPMODE_X;
    reg_OPMODE_Y   = item.OPMODE_Y;
    reg_OPMODE_Z   = item.OPMODE_Z;
    reg_ALUMODE    = item.ALUMODE;
    reg_CARRYIN    = item.CARRYIN;
    reg_CARRYINSEL = item.CARRYINSEL;
    reg_INMODE     = item.INMODE;
end
endfunction

virtual task run_phase(uvm_phase phase);
    bit [47:0] exp_p;
    bit [47:0] act_p;
    forever begin
        wait(expected_q.size() > 0 && actual_q.size() > 0);
        exp_p = expected_q.pop_front();
        act_p = actual_q.pop_front();
        if (act_p === exp_p) begin
            `uvm_info("SCB", $sformatf("DATA MATCH: P expected: %0h, P DUT: %0h", exp_p, act_p), UVM_LOW)
        end
        else begin
            `uvm_error("SCB", $sformatf("DATA MISMATCH: P expected: %0h, P DUT: %0h", exp_p, act_p))
        end
    end
endtask

endclass

`endif