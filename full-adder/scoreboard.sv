class fa_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(fa_scoreboard)
    uvm_analysis_imp #(fa_transaction, fa_scoreboard) sb_ap;
    int pass_count = 0;
    int fail_count = 0;

  function new(string name = "fa_scoreboard", uvm_component parent = null);
        super.new(name, parent);
        sb_ap = new("sb_ap", this);
    endfunction


    function void write(fa_transaction tr);
        bit [1:0] expected;
        expected = tr.a + tr.b + tr.cin;
        if ({tr.cout, tr.sum} == expected) begin
            pass_count++;
      `uvm_info("scoreboard","FULL ADDER TEST PASS",UVM_MEDIUM)
        end
        else begin
            fail_count++;
    `uvm_error("scoreboard",$sformatf("FAIL: Expected=%0b Actual=%0b",expected, {tr.cout, tr.sum}))
        end
    endfunction


    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        $display("FULL ADDER SCOREBOARD");
      $display("pass = %0d", pass_count);
      $display("fail = %0d", fail_count);
    endfunction
endclass
