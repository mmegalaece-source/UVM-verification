class fa_sequence extends uvm_sequence #(fa_transaction);
    `uvm_object_utils(fa_sequence)

    function new(string name="fa_sequence");
        super.new(name);
    endfunction

    task body();
        fa_transaction tr;
        for (int i = 0; i < 8; i++) begin
            tr = fa_transaction::type_id::create("tr");
            start_item(tr);
            tr.a = (i >> 2) & 1;
            tr.b = (i >> 1) & 1;
            tr.cin = i & 1;
            finish_item(tr);
        end
    endtask
endclass


class fa_sequence_extended extends fa_sequence;
    `uvm_object_utils(fa_sequence_extended)

    function new(string name ="fa_sequence_extended");
        super.new(name);
    endfunction

    task body();
        `uvm_info("OVERRIDE","Extended sequence is running", UVM_MEDIUM)
        super.body();
    endtask
endclass
