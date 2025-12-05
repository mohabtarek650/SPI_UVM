package spi_coverage_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"

import spi_config_pkg::*;
import spi_seq_item_pkg::*;


class spi_coverage extends uvm_component;
  `uvm_component_utils(spi_coverage)
  uvm_analysis_export #(spi_seq_item) sp_cov_export;
  uvm_tlm_analysis_fifo #(spi_seq_item) sp_cov_fifo;
  spi_seq_item sp_seq_item_cov;
  
    covergroup cov ;
        
		
		mast_out_hwrite: coverpoint sp_seq_item_cov.o_hwrite {
			bins mast_out_hwrite_2 = {1};
        }
		
		mast_in_pready: coverpoint sp_seq_item_cov.i_hready {
			bins mast_in_pready_1 = {1};
        }	
	//////////////////////////////////////////////////////////////////////////////////////////////	
	mast_r_1: cross mast_out_hwrite, mast_in_pready ;
    /////////////////////////////////////////////////////////////////////////////////////////////
		slv_in_hsel: coverpoint sp_seq_item_cov.i_hselx {
                        bins slv_in_psel_1 = {1};
        }

		slv_in_hwrite: coverpoint sp_seq_item_cov.i_hwrite {
			bins slv_in_hwrite_2 = {1};
        }
		
		slv_out_hready: coverpoint sp_seq_item_cov.o_hreadyout {
			bins slv_out_pready_1 = {1};
        }
		slv_out_hresp: coverpoint sp_seq_item_cov.o_hresp {
                        bins slv_out_pslverr_1 = {0};
        }
		slv_out_hreadyy: coverpoint sp_seq_item_cov.i_hreadyy {
                        bins slv_out_pslverr_1 = {1};
        }
		//////////////////////////////////////////////////////////////////////////////////////////////	
     	slv_r_1: cross slv_in_hsel, slv_in_hwrite ;
	    slv_r_2: cross slv_in_hwrite, slv_out_hready ;
     	slv_r_3: cross slv_out_hready, slv_out_hresp ;
		slv_r_4: cross slv_out_hreadyy, slv_in_hsel ;
		slv_r_5: cross slv_out_hreadyy, slv_out_hready ;
        /////////////////////////////////////////////////////////////////////////////////////////////
		
 	spi_o_spi_flash_csn: coverpoint sp_seq_item_cov.o_spi_flash_csn {
			bins spi_o_spi_flash_csn_1 = {0};
        }
   
		spi_o_spi_flash_so0: coverpoint sp_seq_item_cov.o_spi_flash_so0 {
			bins spi_o_spi_flash_so0_1 = {0};
			bins spi_o_spi_flash_so0_2 = {1};
        }
		spi_o_spi_flash_so1: coverpoint sp_seq_item_cov.o_spi_flash_so1 {
			bins spi_o_spi_flash_so1_1 = {0};
			bins spi_o_spi_flash_so1_2 = {1};
        }
		spi_o_spi_flash_so2: coverpoint sp_seq_item_cov.o_spi_flash_so2 {
			bins spi_o_spi_flash_so2_1 = {0};
			bins spi_o_spi_flash_so2_2 = {1};
        }
		spi_o_spi_flash_so3: coverpoint sp_seq_item_cov.o_spi_flash_so3 {
			bins spi_o_spi_flash_so3_1 = {0};
			bins spi_o_spi_flash_so3_2 = {1};
        }
		
		spi_o_spi_flash_si_io0_oen: coverpoint sp_seq_item_cov.o_spi_flash_si_io0_oen {
			bins spi_o_spi_flash_si_io0_oen_1 = {0};
        }
		spi_o_spi_flash_si_io1_oen: coverpoint sp_seq_item_cov.o_spi_flash_si_io1_oen {
			bins spi_o_spi_flash_si_io1_oen_1 = {0};
        }
		spi_o_spi_flash_si_io2_oen: coverpoint sp_seq_item_cov.o_spi_flash_si_io2_oen {
			bins spi_o_spi_flash_si_io2_oen_1 = {0};
        }
		spi_o_spi_flash_si_io3_oen: coverpoint sp_seq_item_cov.o_spi_flash_si_io3_oen {
			bins spi_o_spi_flash_si_io3_oen_1 = {0};
        }
		
		spi_i_spi_flash_si0: coverpoint sp_seq_item_cov.i_spi_flash_si0 {
			bins spi_i_spi_flash_si0_1 = {0};
			bins spi_i_spi_flash_si0_2 = {1};
        }
		spi_i_spi_flash_si1: coverpoint sp_seq_item_cov.i_spi_flash_si1 {
			bins spi_i_spi_flash_si1_1 = {0};
			bins spi_i_spi_flash_si1_2 = {1};
        }
		spi_i_spi_flash_si2: coverpoint sp_seq_item_cov.i_spi_flash_si2 {
			bins spi_i_spi_flash_si2_1 = {0};
			bins spi_i_spi_flash_si2_2 = {1};
        }
		spi_i_spi_flash_si3: coverpoint sp_seq_item_cov.i_spi_flash_si3 {
			bins spi_i_spi_flash_si3_1 = {0};
			bins spi_i_spi_flash_si3_2 = {1};
        }

		/////////////////////////////////////////////////////////////////////////////////////////
		spi_r_1_1: cross spi_o_spi_flash_csn, spi_o_spi_flash_so0 ;
		spi_r_1_2: cross spi_o_spi_flash_csn, spi_o_spi_flash_so1 ;
		spi_r_1_3: cross spi_o_spi_flash_csn, spi_o_spi_flash_so2 ;
		spi_r_1_4: cross spi_o_spi_flash_csn, spi_o_spi_flash_so3 ;
		spi_r_2: cross spi_o_spi_flash_si_io0_oen, spi_o_spi_flash_so0 ;
		spi_r_3: cross spi_o_spi_flash_si_io1_oen, spi_o_spi_flash_so1 ;
		spi_r_4: cross spi_o_spi_flash_si_io2_oen, spi_o_spi_flash_so2 ;
		spi_r_5: cross spi_o_spi_flash_si_io3_oen, spi_o_spi_flash_so3 ;
		spi_r_2_1: cross spi_o_spi_flash_csn, spi_i_spi_flash_si0 ;
		spi_r_2_2: cross spi_o_spi_flash_csn, spi_i_spi_flash_si1 ;
		spi_r_2_3: cross spi_o_spi_flash_csn, spi_i_spi_flash_si2 ;
		spi_r_2_4: cross spi_o_spi_flash_csn, spi_i_spi_flash_si3 ;
    endgroup

 function new(string name = "spi_coverage", uvm_component parent = null);
    super.new(name, parent);
    cov = new(); // Ensure cov is instantiated here
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    sp_cov_export = new("sp_cov_export", this);
    sp_cov_fifo   = new("sp_cov_fifo", this);
  endfunction
	
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    sp_cov_export.connect(sp_cov_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
      sp_cov_fifo.get(sp_seq_item_cov);
      cov.sample();
    end
  endtask

endclass
endpackage

