package spi_test_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import spi_env_pkg::*;  
  import spi_config_pkg::*; 
  import spi_main_sequence_pkg::*; 

  class spi_test extends uvm_test;
    `uvm_component_utils(spi_test)

    spi_env env;
    spi_config spi_cfg;
    spi_main_sequence sp_main_seq;

    function new(string name = "spi_test", uvm_component parent = null);
      super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      env = spi_env::type_id::create("env", this);
      spi_cfg = spi_config::type_id::create("spi_cfg", this);
      sp_main_seq = spi_main_sequence::type_id::create("sp_main_seq", this);

      if (!uvm_config_db#(virtual spi_arb_if)::get(this, "", "spi_IF", spi_cfg.sp_vif)) begin
        `uvm_fatal("build_phase", "Unable to get the virtual spi interface from uvm_config_db");
      end

      uvm_config_db#(spi_config)::set(this, "*", "CFG", spi_cfg);
    endfunction

    task run_phase(uvm_phase phase);
      super.run_phase(phase);
      phase.raise_objection(this);

      `uvm_info("run_phase"," BEGIN spi AGENT.",UVM_LOW)
      sp_main_seq.start(env.sp_agt.sp_sqr);
      `uvm_info("run_phase"," END spi AGENT.",UVM_LOW)

      

      phase.drop_objection(this);
    endtask

  endclass

endpackage