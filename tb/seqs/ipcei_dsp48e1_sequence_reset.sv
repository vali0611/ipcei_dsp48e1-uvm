`ifndef IPCEI_DSP48E1_SEQUENCE_RESET_SV
`define IPCEI_DSP48E1_SEQUENCE_RESET_SV

class ipcei_dsp48e1_sequence_reset extends ipcei_dsp48e1_sequence_base;

rand ipcei_dsp48e1_seq_item item;

`uvm_object_utils(ipcei_dsp48e1_sequence_reset)

function new(string name = "");
super.new(name);
item = ipcei_dsp48e1_seq_item::type_id::create("item");
endfunction

virtual task body();
start_item(item);
if(!item.randomize())begin
`uvm_fatal("SEQ_RST", "Randomization failed for reset");
end
item.rst_all = 1'b1;
finish_item(item);
endtask


endclass





`endif