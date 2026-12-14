
class fa_transaction extends uvm_sequence_item;
  rand bit a;
  rand bit b;
  rand bit cin;
  bit sum;
  bit cout;

  `uvm_object_utils_begin(fa_transaction)
    `uvm_field_int(a, UVM_ALL_ON)
    `uvm_field_int(b, UVM_ALL_ON)
    `uvm_field_int(cin, UVM_ALL_ON)
    `uvm_field_int(sum, UVM_ALL_ON)
    `uvm_field_int(cout, UVM_ALL_ON)
  `uvm_object_utils_end

  function new(string name = "fa_transaction");
    super.new(name);
  endfunction
  
endclass 
