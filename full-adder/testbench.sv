
`timescale 1ns/1ns

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "interface.sv"
`include "sequence_item.sv"
`include "sequence.sv"
`include "sequencer.sv"
`include "driver.sv"
`include "monitor.sv"
`include "agent.sv"
`include "scoreboard.sv"
`include "coverage.sv"
`include "environment.sv"
`include "test.sv"

module test_bench;
    bit clk = 0;
    always #5 clk = ~clk;
    full_adder_interface intf(clk);
    full_adder dut (
        .a (intf.a),
        .b (intf.b),
        .cin (intf.cin),
        .sum (intf.sum),
      .cout (intf.cout));
    initial begin
 uvm_config_db#(virtual full_adder_interface)::set(null, "*", "vif", intf);
      run_test("fa_test");
    end

    initial begin
        $dumpfile("Waves.vcd");
        $dumpvars(0, test_bench);
    end
endmodule
