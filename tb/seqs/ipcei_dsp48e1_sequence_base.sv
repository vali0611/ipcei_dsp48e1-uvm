`ifndef IPCEI_DSP48E1_SEQUENCE_BASE_SV
`define IPCEI_DSP48E1_SEQUENCE_BASE_SV

class ipcei_dsp48e1_sequence_base extends uvm_sequence#(.REQ(ipcei_dsp48e1_seq_item));
  
  `uvm_declare_p_sequencer(ipcei_dsp48e1_sequencer)
  `uvm_object_utils(ipcei_dsp48e1_sequence_base)
  
  function new(string name = "");
    super.new(name);
  endfunction
  
endclass

`endif