
package spi_main_sequence_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import spi_seq_item_pkg::*;
virtual spi_arb_if sp_vif; // Add virtual interface in the driver

class spi_main_sequence extends uvm_sequence #(spi_seq_item);
 `uvm_object_utils(spi_main_sequence)

spi_seq_item sp_seq_item;

function new(string name = "spi_main_sequence" );
super.new(name);
endfunction

task body();

repeat(1)begin
sp_seq_item = spi_seq_item::type_id::create("sp_seq_item");
start_item(sp_seq_item);

assert(sp_seq_item.randomize());

finish_item(sp_seq_item);



	  
      
end
endtask


endclass
endpackage


 
