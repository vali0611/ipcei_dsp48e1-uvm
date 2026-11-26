`ifndef IPCEI_DSP48E1_ENV_SV
    `define IPCEI_DSP48E1_ENV_SV   

class ipcei_dsp48e1_env extends uvm_env;

    //agent handler
    cfs_apb_agent apb_agent;
    `uvm_component_utils(ipcei_dsp48e1_env);

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

 virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      
      dsp48e1_agent = ipcei_dsp38e1_agent::type_id::create("dsp48e1_agent", this);
    endfunction
    
  endclass

`endif