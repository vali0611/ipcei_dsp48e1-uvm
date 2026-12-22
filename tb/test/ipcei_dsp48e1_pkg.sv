`ifndef IPCEI_DSP48E1_PKG_SV
`define IPCEI_DSP48E1_PKG_SV

package ipcei_dsp48e1_pkg;
import uvm_pkg::*;

`include "uvm_macros.svh"

`include "ipcei_dsp48e1_types.sv"
`include "ipcei_dsp48e1_seq_item.sv"
`include "ipcei_dsp48e1_agent_config.sv"
`include "ipcei_dsp48e1_sequencer.sv"
`include "ipcei_dsp48e1_driver.sv"
`include "ipcei_dsp48e1_monitor.sv"
`include "ipcei_dsp48e1_agent.sv"

`include "ipcei_dsp48e1_sequence_base.sv"
`include "ipcei_dsp48e1_sequence_simple.sv"
`include "ipcei_dsp48e1_sequence_reset.sv"


`include "ipcei_dsp48e1_scoreboard.sv"
`include "ipcei_dsp48e1_env.sv"
`include "ipcei_dsp48e1_test_base.sv"
`include "ipcei_dsp48e1_test.sv"

endpackage 

`endif