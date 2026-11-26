`timescale 1ns/1ps
`ifndef IPCEI_DSP48E1_TESTBENCH_SV
`define IPCEI_DSP48E1_TESTBENCH_SV

module testbench();
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import ipcei_dsp48e1_pkg::*;
  
  logic clk;

  //instance for interface

  ipcei_dsp48e1_if dsp48e1_if(.CLK(clk));

  initial begin
    clk = 0;
    forever begin
        clk =#5ns ~clk;
    end
  end
  initial begin
        uvm_config_db#(virtual ipcei_dsp48e1_if)::set(null, "uvm_test_top.env.agent*", "vif", dsp48e1_if);
        run_test();
    end

  `ifdef USE_DSP48E1
    DSP48E1 #(
        .AREG(1), .BREG(1), .CREG(1), .DREG(1), .ADREG(1),
        .MREG(1), .PREG(1),
        .OPMODEREG(1), .ALUMODEREG(1), .INMODEREG(1),
        .CARRYINREG(1), .CARRYINSELREG(1),
        .USE_DPORT("FALSE"),
        .USE_MULT("MULTIPLY"),
        .USE_SIMD("ONE48")
    ) dut (
        .CLK            (dsp48e1_if.CLK),

        // principle inputs
        .A              (dsp48e1_if.A),
        .B              (dsp48e1_if.B),
        .C              (dsp48e1_if.C),
        .D              (dsp48e1_if.D),
        .OPMODE         (dsp48e1_if.OPMODE),
        .ALUMODE        (dsp48e1_if.ALUMODE),
        .CARRYIN        (dsp48e1_if.CARRYIN),
        .CARRYINSEL     (dsp48e1_if.CARRYINSEL),
        .INMODE         (dsp48e1_if.INMODE),

        // Clock Enables
        .CEA1           (dsp48e1_if.CEA1),
        .CEA2           (dsp48e1_if.CEA2),
        .CEB1           (dsp48e1_if.CEB1),
        .CEB2           (dsp48e1_if.CEB2),
        .CEC            (dsp48e1_if.CEC),
        .CED            (dsp48e1_if.CED),
        .CEM            (dsp48e1_if.CEM),
        .CEP            (dsp48e1_if.CEP),
        .CEAD           (dsp48e1_if.CEAD),
        .CEALUMODE      (dsp48e1_if.CEALUMODE),
        .CECTRL         (dsp48e1_if.CECTRL),
        .CECARRYIN      (dsp48e1_if.CECARRYIN),
        .CEINMODE       (dsp48e1_if.CEINMODE),

        // Resets
        .RSTA           (dsp48e1_if.RSTA),
        .RSTB           (dsp48e1_if.RSTB),
        .RSTC           (dsp48e1_if.RSTC),
        .RSTD           (dsp48e1_if.RSTD),
        .RSTM           (dsp48e1_if.RSTM),
        .RSTP           (dsp48e1_if.RSTP),
        .RSTCTRL        (dsp48e1_if.RSTCTRL),
        .RSTALLCARRYIN  (dsp48e1_if.RSTALLCARRYIN),
        .RSTALUMODE     (dsp48e1_if.RSTALUMODE),
        .RSTINMODE      (dsp48e1_if.RSTINMODE),

        // cascade inputs (0 for single-slice)
        .ACIN           (30'd0),
        .BCIN           (18'd0),
        .PCIN           (48'd0),
        .CARRYCASCIN    (1'b0),
        .MULTSIGNIN     (1'b0),

        // principle outputs
        .P              (dsp48e1_if.P),
        .CARRYOUT       (dsp48e1_if.CARRYOUT),
        .PATTERNDETECT  (dsp48e1_if.PATTERNDETECT),
        .PATTERNBDETECT (dsp48e1_if.PATTERNBDETECT),
        .OVERFLOW       (dsp48e1_if.OVERFLOW),
        .UNDERFLOW      (dsp48e1_if.UNDERFLOW),

        // cascade outputs (0 for single-slice)
        .ACOUT          (),
        .BCOUT          (),
        .PCOUT          (),
        .CARRYCASCOUT   (),
        .MULTSIGNOUT    ()
    );
`endif

endmodule

`endif