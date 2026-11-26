`ifndef IPCEI_DSP48E1_AGENT_SV
`define IPCEI_DSP48E1_AGENT_SV

class ipcei_dsp48e1_agent extends uvm_agent;

ipcei_dsp48e1_agent_config agent_config;

//Sequencer handler
ipcei_dsp48e1_sequencer sequencer;

`uvm_component_utils(ipcei_dsp48e1_agent)

function new(string name = "" uvm_component parent);
super.new(name, parent);
endfunction

virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);

agent_config = ipcei_dsp48e1_agent_config::type_id::create("agent_config", this);


if(agent_config.get_active_passive() == UVM_ACTIVE)begin
      sequencer = cfs_apb_sequencer::type_id::create("sequencer", this);
      driver = cfs_apb_driver::type_id::create("driver", this);
    end

endfunction

virtual function connect_phase(uvm_phase phase);

ipcei_dsp48e1_vif vif;
super.connect_phase(phase);
if(uvm_config_db#(ipcei_dsp48e1_vif)::get(this, "", "vif", vif)== 0) begin
      `uvm_fatal("DSP_NO_VIF", "Could not get from DSP config_db virtual interface");
    end
        else begin
          agent_config.set_vif(vif);
        end

//TODO: WHEN CREATING DRIVER 
endfunction

endclass

`endif