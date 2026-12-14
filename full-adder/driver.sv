class fa_driver extends uvm_driver #(fa_transaction);
    `uvm_component_utils(fa_driver)
    virtual full_adder_interface vif;

    function new(string name = "fa_driver",uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual full_adder_interface)::get(this, "", "vif", vif)) begin
    `uvm_fatal("driver", "Virtual interface not found")
        end
    endfunction

    task run_phase(uvm_phase phase);
        fa_transaction tr;
        forever begin
            seq_item_port.get_next_item(tr);
            @(negedge vif.clk);
            vif.a = tr.a;
            vif.b = tr.b;
            vif.cin = tr.cin;
          `uvm_info("driver",$sformatf("a=%0b b=%0b cin=%0b",tr.a, tr.b, tr.cin),UVM_MEDIUM)
            seq_item_port.item_done();
        end
    endtask
endclass
