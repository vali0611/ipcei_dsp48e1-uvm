`ifndef IPCEI_DSP48E1_AGENT_SV
`define IPCEI_DSP48E1_AGENT_SV

class ipcei_dsp48e1_agent extends uvm_agent;

ipcei_dsp48e1_agent_config agent_config;

//Sequencer handler
ipcei_dsp48e1_sequencer sequencer;

//Driver handler
ipcei_dsp48e1_driver driver;

//Monitor handler
ipcei_dsp48e1_monitor monitor;

`uvm_component_utils(ipcei_dsp48e1_agent)

function new(string name = "", uvm_component parent);
super.new(name, parent);
endfunction

virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);

agent_config = ipcei_dsp48e1_agent_config::type_id::create("agent_config", this);

// Creare monitor (exista mereu, si la ACTIVE si la PASSIVE)
monitor = ipcei_dsp48e1_monitor::type_id::create("monitor", this);


if(agent_config.get_active_passive() == UVM_ACTIVE)begin
      sequencer = ipcei_dsp48e1_sequencer::type_id::create("sequencer", this);
      driver = ipcei_dsp48e1_driver::type_id::create("driver", this);
    end

endfunction

virtual function void connect_phase(uvm_phase phase);

ipcei_dsp48e1_vif vif;
super.connect_phase(phase);
if(uvm_config_db#(ipcei_dsp48e1_vif)::get(this, "", "vif", vif)== 0) begin
      `uvm_fatal("DSP_NO_VIF", "Could not get from DSP config_db virtual interface");
    end
        else begin
          agent_config.set_vif(vif);
        end

    // Pasare agent_config catre monitor (pentru acces la vif)
    monitor.agent_config = agent_config;
    
    if(agent_config.get_active_passive() == UVM_ACTIVE)begin
      driver.agent_config = agent_config;
      driver.seq_item_port.connect(sequencer.seq_item_export);
    end

endfunction

endclass

`endif