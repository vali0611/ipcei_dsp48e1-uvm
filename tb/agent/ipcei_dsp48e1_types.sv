`ifndef IPCEI_DSP48E1_TYPES_SV
`define IPCEI_DSP48E1_TYPES_SV

typedef virtual ipcei_dsp48e1_if ipcei_dsp48e1_vif;

typedef enum {UVM_ACTIVE, UVM_PASSIVE} uvm_active_passive_enum;

//OPMODE
typedef enum {OP_X_ZERO = 2'b00, OP_X_M = 2'b01, OP_X_P = 2'b10, OP_X_AB = 2'b11} dsp48e1_opmode_x;

typedef enum {OP_Y_ZERO = 2'b00, OP_Y_M = 2'b01, OP_Y_ONES = 2'b10, OP_Y_C = 2'b11} dsp48e1_opmode_y;

typedef enum {OP_Z_ZERO = 3'b000, OP_Z_PCIN = 3'b001, OP_Z_P = 3'b010, OP_Z_C = 3'b011, OP_Z_P_MACC_EXT = 3'b100, OP_Z_PCIN_SHIFT17 = 3'b101, OP_Z_P_SHIFT17 = 3'b110 } dsp48e1_opmode_z;

//ALUMODE
typedef enum {ALU_ADD = 4'b0000, ALU_NOTZ_ADD = 4'b0001, ALU_NOT_ADD = 4'b0010, ALU_SUB = 4'b0011, ALU_XOR_XNOR_0 = 4'b0100, ALU_XNOR_XOR_0 = 4'b0101, ALU_XNOR_XOR_1 = 4'b0110, ALU_XOR_XNOR_1 = 4'b0111, ALU_AND_OR = 4'b1100, ALU_AND_OR_NOTZ = 4'b1101, ALU_NAND_NOR = 4'b11１０， ALU_NOTX_OR_AND = 4'b１１１１} dsp48e1_alumode;

`endif