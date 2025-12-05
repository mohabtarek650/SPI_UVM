
package spi_scoreboard_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import spi_seq_item_pkg::*;
import spi_config_pkg::*;

class apb_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(spi_scoreboard)
  
  uvm_analysis_export #(spi_seq_item) sp_sb_export;
  uvm_tlm_analysis_fifo #(spi_seq_item) sp_sb_fifo;
 spi_seq_item sp_seq_item_sb;


 ////////////////////////////////////////////////////////////////////////////////////////////////////////////
  int spi_error_count = 0;
  int spi_correct_count = 0;

  function new(string name = "spi_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    sp_sb_export = new("sp_sb_export", this);
    sp_sb_fifo  = new("sp_sb_fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    sp_sb_export.connect(sp_sb_fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      sp_sb_fifo.get(sp_seq_item_sb);
     
      spi_ref_model(sp_seq_item_sb);


	  ///////////////////////////////////////////////////////////////////////////////////////////
      if (sp_seq_item_sb.o_rd_data != o_rd_data_ref &&
          sp_seq_item_sb.o_rd_valid != o_rd_valid_ref &&
          sp_seq_item_sb.o_ready != o_ready_ref &&
          sp_seq_item_sb.o_pwdata != o_pwdata_ref &&
          sp_seq_item_sb.o_paddr != o_paddr_ref &&
          sp_seq_item_sb.o_psel != o_psel_ref &&
          sp_seq_item_sb.o_pwrite != o_pwrite_ref &&
          sp_seq_item_sb.o_penable != o_penable_ref) begin
        `uvm_info("run_phase", $sformatf("Comparison failed : %s", sp_seq_item_sb.convert2string()), UVM_HIGH);
	//	`uvm_info("run_phase", $sformatf("Error: Mismatch REFF = ,o_rd_data_ref=%d,full=%d,empty=%d,overflow=%d,underflow=%d,almostfull=%d,almostempty=%d",data_out_ref,full_ref,empty_ref,overflow_ref,underflow_ref,almostfull_ref,almostempty_ref), UVM_HIGH);;
        spi_error_count++;
      end else begin
        `uvm_info("run_phase", $sformatf("Correct out : %s", sp_seq_item_sb.convert2string()), UVM_HIGH);
        spi_correct_count++;
      end
	  
    end
    
  endtask

  task spi_ref_model(spi_apb_seq_item sp_seq_item_chk);
  
    // Reset behavior for spi
    if (!sp_seq_item_chk.i_rstn_apb) begin
        o_rd_data_ref = 0;
        o_rd_valid_ref = 0;
        o_ready_ref = 0;
        o_pwdata_ref = 0;
        o_paddr_ref = 0;
        o_psel_ref = 0;
        o_penable_ref = 0;
        o_pwrite_ref = 0;
    end else begin
        // Write transaction: i_rd0_wr1 = 1
        if (sp_seq_item_chk.i_valid && sp_seq_item_chk.i_rd0_wr1) begin
            if (sp_seq_item_chk.o_ready) begin
                o_pwdata_ref = sp_seq_item_chk.i_wr_data;
                o_paddr_ref = sp_seq_item_chk.i_addr;
                o_pwrite_ref = sp_seq_item_chk.i_rd0_wr1;
                o_psel_ref = 1;
                o_penable_ref = 1;
            end
        end
        // Read transaction: i_rd0_wr1 = 0
        else if (sp_seq_item_chk.i_valid && !sp_seq_item_chk.i_rd0_wr1) begin
            if (sp_seq_item_chk.o_ready) begin
                o_paddr_ref = sp_seq_item_chk.i_addr;
                o_pwrite_ref = sp_seq_item_chk.i_rd0_wr1;
                o_psel_ref = 1;
                o_penable_ref = 1;
            end
        end
    end
endtask



  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("report_phase", $sformatf("Total successful spi transactions: %0d, Total failed transactions: %0d", spi_correct_count, spi_error_count), UVM_MEDIUM);
  endfunction
endclass
endpackage
