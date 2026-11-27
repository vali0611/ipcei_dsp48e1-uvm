`ifndef IPCEI_DSP48E1_SEQUENCER_SV
`define IPCEI_DSP48E1_SEQUENCER_SV
class ipcei_dsp48e1_sequencer extends uvm_sequencer#(.REQ(ipcei_dsp48e1_seq_item));

`uvm_component_utils(ipcei_dsp48e1_sequencer)

function new(string name = "", uvm_component parent);

    super.new(name, parent);
endfunction

endclass

`endif