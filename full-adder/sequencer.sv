class fa_sequencer extends uvm_sequencer #(fa_transaction);
    `uvm_component_utils(fa_sequencer)
    function new(string name = "fa_sequencer",uvm_component parent = null);
        super.new(name, parent);
    endfunction
endclass
