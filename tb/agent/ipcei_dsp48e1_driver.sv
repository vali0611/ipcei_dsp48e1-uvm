`ifndef IPCEI_DSP48E1_DRIVER_SV
`define IPCEI_DSP48E1_DRIVER_SV

class ipcei_dsp48e1_driver extends uvm_driver#(.REQ(ipcei_dsp48e1_seq_item));
ipcei_dsp48e1_vif vif;
ipcei_dsp48e1_agent_config agent_config;

`uvm_component_utils(ipcei_dsp48e1_driver)

function new (string name = "" , uvm_component parent);
super.new(name, parent);
endfunction

virtual task run_phase(uvm_phase phase);
drive_transactions();
endtask

protected virtual task drive_transactions();
vif = agent_config.get_vif();

vif.A             <= '0;
    vif.B             <= '0;
    vif.C             <= '0;
    vif.D             <= '0;
    vif.CARRYIN       <= 1'b0;
    vif.OPMODE        <= 7'b000_00_00;
    vif.ALUMODE       <= 4'b0000;
    vif.CARRYINSEL    <= 3'b000;
    vif.INMODE        <= 5'b00000;

    vif.CEA1          <= 1'b0;
    vif.CEA2          <= 1'b0;
    vif.CEB1          <= 1'b0;
    vif.CEB2          <= 1'b0;
    vif.CEC           <= 1'b0;
    vif.CED           <= 1'b0;
    vif.CEM           <= 1'b0;
    vif.CEP           <= 1'b0;
    vif.CEAD          <= 1'b0;
    vif.CEALUMODE     <= 1'b0;
    vif.CECTRL        <= 1'b0;
    vif.CECARRYIN     <= 1'b0;
    vif.CEINMODE      <= 1'b0;

    vif.RSTA          <= 1'b0;
    vif.RSTB          <= 1'b0;
    vif.RSTC          <= 1'b0;
    vif.RSTD          <= 1'b0;
    vif.RSTM          <= 1'b0;
    vif.RSTP          <= 1'b0;
    vif.RSTCTRL       <= 1'b0;
    vif.RSTALLCARRYIN <= 1'b0;
    vif.RSTALUMODE    <= 1'b0;
    vif.RSTINMODE     <= 1'b0;

    forever begin
        ipcei_dsp48e1_seq_item item;

        seq_item_port.get_next_item(item);

        drive_transaction(item);

        seq_item_port.item_done();
    end
endtask

protected virtual task drive_transaction(ipcei_dsp48e1_seq_item item);
@(posedge vif.CLK);

    // Date & control operational
    vif.A             <= item.A;
    vif.B             <= item.B;
    vif.C             <= item.C;
    vif.D             <= item.D;
    vif.CARRYIN       <= item.CARRYIN;
    vif.OPMODE        <= {item.OPMODE_Z, item.OPMODE_Y, item.OPMODE_X};
    vif.ALUMODE       <= item.ALUMODE;
    vif.CARRYINSEL    <= item.CARRYINSEL;
    vif.INMODE        <= item.INMODE;

    // Clock Enables
    vif.CEA1          <= item.ce_all;
    vif.CEA2          <= item.ce_all;
    vif.CEB1          <= item.ce_all;
    vif.CEB2          <= item.ce_all;
    vif.CEC           <= item.ce_all;
    vif.CED           <= item.ce_all;
    vif.CEM           <= item.ce_all;
    vif.CEP           <= item.ce_all;
    vif.CEAD          <= item.ce_all;
    vif.CEALUMODE     <= item.ce_all;
    vif.CECTRL        <= item.ce_all;
    vif.CECARRYIN     <= item.ce_all;
    vif.CEINMODE      <= item.ce_all;

    // Resets
    vif.RSTA          <= item.rst_all;
    vif.RSTB          <= item.rst_all;
    vif.RSTC          <= item.rst_all;
    vif.RSTD          <= item.rst_all;
    vif.RSTM          <= item.rst_all;
    vif.RSTP          <= item.rst_all;
    vif.RSTCTRL       <= item.rst_all;
    vif.RSTALLCARRYIN <= item.rst_all;
    vif.RSTALUMODE    <= item.rst_all;
    vif.RSTINMODE     <= item.rst_all;

    `uvm_info("DRV", item.convert2string(), UVM_HIGH)

endtask

endclass

`endif