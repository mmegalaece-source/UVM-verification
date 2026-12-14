class fa_test extends uvm_test;
    `uvm_component_utils(fa_test)
    fa_env env;

    function new(string name = "fa_test",uvm_component parent = null);
        super.new(name, parent);
    endfunction


    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
      // Factory Override
        fa_sequence::type_id::set_type_override(
          fa_sequence_extended::get_type());
        env = fa_env::type_id::create("env", this);
    endfunction
  
  // END OF ELABORATION PHASE
    function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
      $display("\n=====END OF ELABORATION =======");
        uvm_top.print_topology();
    endfunction

    task run_phase(uvm_phase phase);
        fa_sequence seq;
        phase.raise_objection(this);
        seq = fa_sequence::type_id::create("seq");
        seq.start(env.agent.seqr);
        #20;
        phase.drop_objection(this);
    endtask
endclass
