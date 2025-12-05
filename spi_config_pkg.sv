
package spi_config_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  class spi_config extends uvm_object;
    `uvm_object_utils(spi_config)

    virtual spi_arb_if sp_vif;

    function new(string name = "spi_config");
      super.new(name);
    endfunction
  endclass
endpackage



