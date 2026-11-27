`ifndef IPCEI_DSP48E1_ENV_SV
    `define IPCEI_DSP48E1_ENV_SV   

class ipcei_dsp48e1_env extends uvm_env;

    //agent handler
    ipcei_dsp48e1_agent agent;
    `uvm_component_utils(ipcei_dsp48e1_env)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

 virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      
      agent = ipcei_dsp48e1_agent::type_id::create("agent", this);
    endfunction
    
  endclass

`endif