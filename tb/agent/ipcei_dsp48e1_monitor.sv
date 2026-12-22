`ifndef IPCEI_DSP48E1_MONITOR_SV
`define IPCEI_DSP48E1_MONITOR_SV

class ipcei_dsp48e1_monitor extends uvm_monitor;
//pointer to agent config
ipcei_dsp48e1_agent_config agent_config;

uvm_analysis_port#(ipcei_dsp48e1_seq_item) output_port;

`uvm_component_utils (ipcei_dsp48e1_monitor)

function new (string name = "" , uvm_component parent);
super.new(name, parent);

output_port = new("output_port", this);
endfunction

virtual task run_phase(uvm_phase phase);
collect_transactions();
endtask

protected virtual task collect_transactions();
forever begin
    collect_transaction();
end
endtask

protected virtual task collect_transaction();

    ipcei_dsp48e1_vif vif = agent_config.get_vif();
    ipcei_dsp48e1_seq_item item = ipcei_dsp48e1_seq_item::type_id::create("item");

    while(vif.CEP !== 1'b1 && vif.RSTP !== 1'b1) begin
        @(posedge vif.CLK);
    end
        item.A = vif.A;
        item.B = vif.B;
        item.C = vif.C;
        item.D = vif.D;

        item.OPMODE_X = dsp48e1_opmode_x'(vif.OPMODE[1:0]);
        item.OPMODE_Y = dsp48e1_opmode_y'(vif.OPMODE[3:2]);
        item.OPMODE_Z = dsp48e1_opmode_z'(vif.OPMODE[6:4]);
        item.ALUMODE  = dsp48e1_alumode'(vif.ALUMODE);

        item.CARRYIN    = vif.CARRYIN;
        item.CARRYINSEL = vif.CARRYINSEL;
        item.INMODE     = vif.INMODE;

        item.ce_all  = vif.CEP;
        item.rst_all = vif.RSTP;

        item.P              = vif.P;
        item.CARRYOUT       = vif.CARRYOUT;
        item.PATTERNDETECT  = vif.PATTERNDETECT;
        item.PATTERNBDETECT = vif.PATTERNBDETECT;
        item.OVERFLOW       = vif.OVERFLOW;
        item.UNDERFLOW      = vif.UNDERFLOW;

    output_port.write(item);
    `uvm_info("Monitor", $sformatf("Monitored item:: %0s", item.convert2string()), UVM_HIGH);
    @(posedge vif.CLK);

endtask

endclass

`endif