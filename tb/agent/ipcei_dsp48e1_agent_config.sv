`ifndef IPCEI_DSP48E1_AGENT_CONFIG_SV
`define IPCEI_DSP48E1_AGENT_CONFIG_SV

class ipcei_dsp48e1_agent_config extends uvm_component;

`uvm_component_utils(ipcei_dsp48e1_agent_config)

local ipcei_dsp48e1_vif vif;

local uvm_active_passive_enum active_passive;

function new (string name = "", uvm_component parent);
super.new(name, parent);

active_passive = UVM_ACTIVE;
endfunction

virtual function ipcei_dsp48e1_vif get_vif();
return vif;
endfunction

virtual function void set_vif(ipcei_dsp48e1_vif value);
if(vif == null) begin
    vif = value;
end
else begin
    `uvm_fatal("ALGORITHM_ISSUE", "Trying to set the DSP virtual interface more than once");
end
endfunction

virtual function uvm_active_passive_enum get_active_passive();
return active_passive;
endfunction

virtual function void set_active_passive(uvm_active_passive_enum value);
active_passive = value;
endfunction

virtual function void start_of_simulation_phase(uvm_phase phase);
super.start_of_simulation_phase(phase);
if(get_vif() == null)begin
        `uvm_fatal("ALGORITHM_ISSUE", "The DSP interface is not configured at \"start of simulation\" phase");
      end
      else begin
        `uvm_info("DSP_CONFIG", "The DSP interface is configured at \"start of simulation\" phase", UVM_LOW);
      end
endfunction


endclass

`endif