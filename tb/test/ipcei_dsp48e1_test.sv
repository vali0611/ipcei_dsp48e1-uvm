`ifndef IPCEI_DSP48E1_TEST_SV
`define IPCEI_DSP48E1_TEST_SV
class ipcei_dsp48e1_test extends ipcei_dsp48e1_test_base;
  `uvm_component_utils(ipcei_dsp48e1_test)
  function new(string name = "", uvm_component parent);
    super.new(name, parent);
  endfunction

virtual task run_phase(uvm_phase phase);
  phase.raise_objection(this, "TEST_DONE");
  #(100ns);

    begin
    ipcei_dsp48e1_sequence_simple seq_simple = ipcei_dsp48e1_sequence_simple::type_id::create("seq_simple");
    if (!seq_simple.randomize()) begin
      `uvm_fatal("TEST", "Randomization failed for seq_simple")
    end
    seq_simple.start(env.agent.sequencer);
  end
  `uvm_info("DEBUG", "end of test", UVM_LOW)
  #(100ns);
  phase.drop_objection(this, "TEST_DONE");
endtask
  
endclass
`endif