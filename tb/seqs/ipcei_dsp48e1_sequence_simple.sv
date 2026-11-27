`ifndef IPCEI_DSP48E1_SEQUENCE_SIMPLE_SV
`define IPCEI_DSP48E1_SEQUENCE_SIMPLE_SV

class ipcei_dsp48e1_sequence_simple extends ipcei_dsp48e1_sequence_base;
    
    rand ipcei_dsp48e1_seq_item item;

`uvm_object_utils(ipcei_dsp48e1_sequence_simple)

    function new(string name = "");
        super.new(name);
    item = ipcei_dsp48e1_seq_item::type_id::create("item");
    endfunction

virtual task body();
    start_item(item);
    finish_item(item);
endtask

endclass

`endif