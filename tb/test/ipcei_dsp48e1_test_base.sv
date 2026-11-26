`ifndef IPCEI_DSP48E1_TEST_BASE_SV
`define IPCEI_DSP48E1_TEST_BASE_SV

class ipcei_dsp48e1_test_base extends uvm_test;
  
  ipcei_dsp48e1_env env;
  
  `uvm_component_utils(ipcei_dsp48e1_test_base)
  function new(string name = "", uvm_component parent);
    super.new(name, parent);
                           
  endfunction
  
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    env = ipcei_dsp48e1_env::type_id::create("env", this);
    
    
  endfunction
  
endclass

`endif