`ifndef IPCEI_DSP48E1_TEST_SV
`define IPCEI_DSP48E1_TEST_SV
class ipcei_dsp48e1_test extends ipcei_dsp48e1_test_base;
  `uvm_component_utils(ipcei_dsp48e1_test)
  function new(string name = "", uvm_component parent);
    super.new(name, parent);
  endfunction

virtual task run_phase(uvm_phase phase);
  // Declare sequence handle
  ipcei_dsp48e1_sequence_simple seq_simple;
  ipcei_dsp48e1_sequence_reset seq_reset;

  phase.raise_objection(this, "TEST_DONE");
  #(100ns);

  // Run 5 consecutive randomized transactions
  repeat (5) begin
    seq_simple = ipcei_dsp48e1_sequence_simple::type_id::create("seq_simple");
    if (!seq_simple.item.randomize()) begin
      `uvm_fatal("TEST", "Randomization failed for seq_simple.item")
    end
    seq_simple.start(env.agent.sequencer);
  end
  begin
  seq_reset = ipcei_dsp48e1_sequence_reset::type_id::create("seq_reset");
    seq_reset.start(env.agent.sequencer);
  end
  repeat (5) begin
    seq_simple = ipcei_dsp48e1_sequence_simple::type_id::create("seq_simple");
    if (!seq_simple.item.randomize()) begin
      `uvm_fatal("TEST", "Randomization failed for seq_simple.item")
    end
    seq_simple.start(env.agent.sequencer);
  end

  `uvm_info("DEBUG", "end of test", UVM_LOW)
  #(100ns);
  phase.drop_objection(this, "TEST_DONE");
endtask
  
endclass
`endif