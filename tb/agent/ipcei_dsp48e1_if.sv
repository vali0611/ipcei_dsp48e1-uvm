`ifndef IPCEI_DSP48E1_IF_SV
`define IPCEI_DSP48E1_IF_SV

interface ipcei_dsp48e1_if(input logic CLK);
//input 
logic [29:0] A;
logic [17:0] B;
logic [47:0] C;
logic [24:0] D;
logic [6:0] OPMODE;
logic [3:0] ALUMODE;
logic CARRYIN
logic [2:0] CARRYINSEL;
logic [4:0] INMODE;

logic CEA_1
logic CEA_2
logic CEB_1 
logic CEB_2
logic CEC
logic CED
logic CEM
logic CEP
logic CEAD

logic CEALUMODE
logic CECTRL
logic CECARRYIN
logic CEINMODE

logic RSTA;
logic RSTB;
logic [29:0] ACOUT;
logic [17:0] BCOUT;
logic [47:0] PCOUT;
logic [47:0] P;
logic [3:0] CARRYOUT;
logic CARRYCASCOUT;
logic MULTSIGNOUT;
logic PATTERNDETECT;
logic PATTERNBDETECT;
logic OVERFLOW;
logic UNDERFLOW;
logic RSTC;
logic RSTD;
logic RSTM;
logic RSTP;
logic RSTCTRL;
logic RSTALLCARRYIN;
logic RSTALUMODE;
logic RSTINMODE;
logic [29:0] ACIN;
logic [17:0] BCIN;
logic [47:0] PCIN;
logic CARRYCASCIN;
logic MULTSIGNIN;
//output
logic [29:0] ACOUT;
logic [17:0] BCOUT;
logic [47:0] PCOUT;
logic [47:0] P;
logic [3:0] CARRYOUT;
logic CARRYCASCOUT;
logic MULTSIGNOUT;
logic PATTERNDETECT;
logic PATTERNBDETECT;
logic OVERFLOW;
logic UNDERFLOW;
  
endinterface

`endif