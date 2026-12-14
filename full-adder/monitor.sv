class fa_monitor extends uvm_monitor;
    `uvm_component_utils(fa_monitor)
    virtual full_adder_interface vif;
    uvm_analysis_port #(fa_transaction) mon_ap;

    function new(string name = "fa_monitor",uvm_component parent = null);
        super.new(name, parent);
        mon_ap = new("mon_ap", this);
    endfunction


    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual full_adder_interface)::get(this, "", "vif", vif)) begin
     `uvm_fatal("monitor", "Virtual interface not found")
        end
    endfunction


    task run_phase(uvm_phase phase);
        fa_transaction tr;
        forever begin
            @(posedge vif.clk);
            #1;
            tr = fa_transaction::type_id::create("tr");
            tr.a = vif.a;
            tr.b = vif.b;
            tr.cin = vif.cin;
            tr.sum = vif.sum;
            tr.cout = vif.cout;
   `uvm_info("MONITOR",$sformatf("a=%0b b=%0b cin=%0b sum=%0b cout=%0b",tr.a, tr.b, tr.cin, tr.sum, tr.cout),UVM_MEDIUM)
            mon_ap.write(tr);
        end
    endtask
endclass
