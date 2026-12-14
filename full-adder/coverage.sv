class fa_coverage extends uvm_subscriber #(fa_transaction);
    `uvm_component_utils(fa_coverage)
    bit a, b, cin;
    covergroup fa_cg;
        cp_a: coverpoint a;
        cp_b: coverpoint b;
        cp_cin: coverpoint cin;
        input_cross: cross cp_a,cp_b,cp_cin;
    endgroup


    function new(string name ="fa_coverage",uvm_component parent = null);
        super.new(name, parent);
        fa_cg = new();
    endfunction


    function void write(fa_transaction t);
        a = t.a;
        b = t.b;
        cin = t.cin;
        fa_cg.sample();
    endfunction


    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        $display("FULL ADDER FUNCTIONAL COVERAGE");
        $display("A COVERAGE = %0.2f%%",
                 fa_cg.cp_a.get_coverage());
        $display("B COVERAGE = %0.2f%%",
                 fa_cg.cp_b.get_coverage());
        $display("CIN COVERAGE = %0.2f%%",
                 fa_cg.cp_cin.get_coverage());
      $display("CROSS COVERAGE =  %0.2f%%",fa_cg.input_cross.get_coverage());
    endfunction
endclass
