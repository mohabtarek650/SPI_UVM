
package spi_env_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"

import spi_agent_pkg::*;
//import spi_scoreboard_pkg::*;
import spi_coverage_pkg::*;
import spi_sequencer_pkg::*; 
  
class spi_env extends uvm_env;
   `uvm_component_utils(spi_env)
   
  spi_agent sp_agt;
 //  spi_scoreboard sb;
   spi_coverage cov;
  spi_sequencer sp_seqr;
   
   function new(string name = "spi_env", uvm_component parent = null);
      super.new(name, parent);
   endfunction
   
   function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      sp_agt =spi_agent::type_id::create("sp_agt", this);
    //  sb = spi_scoreboard::type_id::create("sb", this);
      cov = spi_coverage::type_id::create("cov", this);
	  sp_seqr =spi_sequencer::type_id::create("sp_seqr", this);
   endfunction // build_phase
   
   function void connect_phase(uvm_phase phase);
    //  sp_agt.agt_ap.connect(sb.sp_sb_export);
      sp_agt.agt_ap.connect(cov.sp_cov_export);
   endfunction
endclass
endpackage
