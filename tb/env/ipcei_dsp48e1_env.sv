`ifndef IPCEI_DSP48E1_ENV_SV
    `define IPCEI_DSP48E1_ENV_SV   

class ipcei_dsp48e1_env extends uvm_env;

    //agent handler
    ipcei_dsp48e1_agent agent;
    //scoreboard handler 
    ipcei_dsp48e1_scoreboard scoreboard;
    
    `uvm_component_utils(ipcei_dsp48e1_env)

    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction

 virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      agent = ipcei_dsp48e1_agent::type_id::create("agent", this);
      scoreboard = ipcei_dsp48e1_scoreboard::type_id::create("scoreboard", this);

    endfunction

    virtual function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
      agent.monitor.output_port.connect(scoreboard.analysis_export);
    endfunction
    
  endclass

`endif