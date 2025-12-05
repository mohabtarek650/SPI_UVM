
package spi_agent_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import spi_driver_pkg::*;
import spi_monitor_pkg::*;
import spi_main_sequence_pkg::*;
import spi_seq_item_pkg::*;
import spi_config_pkg::*;
import spi_sequencer_pkg::*;

class spi_agent extends uvm_agent;
  `uvm_component_utils(spi_agent);
  spi_sequencer sp_sqr;  
  spi_driver sp_drv;
  spi_monitor sp_mon;
  spi_config sp_cfg;
  uvm_analysis_port #(spi_seq_item) agt_ap;

  function new(string name = "spi_agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(spi_config)::get(this, "", "CFG", sp_cfg)) begin
      `uvm_fatal("build_phase", "Unable to get configuration object");
    end else begin
      `uvm_info("spi Agent", "Configuration object retrieved successfully", UVM_MEDIUM);
    end
    sp_sqr = spi_sequencer::type_id::create("sp_sqr", this);
    sp_drv = spi_driver::type_id::create("sp_drv", this);
    sp_mon = spi_monitor::type_id::create("sp_mon", this);
    agt_ap = new("agt_ap", this);
    `uvm_info("spi Agent", "Driver, Monitor, and Sequence created", UVM_MEDIUM);
  endfunction

  function void connect_phase(uvm_phase phase);
      sp_drv.sp_vif = sp_cfg.sp_vif; 
      sp_mon.sp_vif = sp_cfg.sp_vif;
	  sp_drv.seq_item_port.connect(sp_sqr.seq_item_export); 
	  sp_mon.mon_ap.connect(agt_ap); 
      `uvm_info("spi Agent", "Connections to spER interface established", UVM_MEDIUM);
  endfunction
endclass
endpackage
