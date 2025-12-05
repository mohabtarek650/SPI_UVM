

package spi_monitor_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import spi_seq_item_pkg::*;

class spi_monitor extends uvm_monitor;
   `uvm_component_utils(spi_monitor)
     virtual spi_arb_if sp_vif;
  spi_seq_item rsp_seq_item;
   uvm_analysis_port #(spi_seq_item) mon_ap;
   
   function new(string name = "spi_monitor", uvm_component parent = null);
      super.new(name, parent);
   endfunction
   
   function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      mon_ap = new("mon_ap", this);
   endfunction: build_phase
   
		 
		 
   task run_phase(uvm_phase phase);
      super.run_phase(phase);
      forever begin
         rsp_seq_item =spi_seq_item::type_id::create("rsp_seq_item");
		 
         @(negedge sp_vif.i_clk_spi_flash);
		 rsp_seq_item.i_rstn_spi_flash = sp_vif.i_rstn_spi_flash;   
         rsp_seq_item.o_spi_flash_irq = sp_vif.o_spi_flash_irq;    
		 rsp_seq_item.o_spi_flash_csn = sp_vif.o_spi_flash_csn;    
         rsp_seq_item.o_spi_flash_so0 = sp_vif.o_spi_flash_so0;     
         rsp_seq_item.o_spi_flash_so1 = sp_vif.o_spi_flash_so1;     
         rsp_seq_item.o_spi_flash_so2 = sp_vif.o_spi_flash_so2;    
         rsp_seq_item.o_spi_flash_so3 = sp_vif.o_spi_flash_so3;    
         rsp_seq_item.o_spi_flash_si_io0_oen = sp_vif.o_spi_flash_si_io0_oen;
         rsp_seq_item.o_spi_flash_si_io1_oen = sp_vif.o_spi_flash_si_io1_oen;
         rsp_seq_item.o_spi_flash_si_io2_oen = sp_vif.o_spi_flash_si_io2_oen;
         rsp_seq_item.o_spi_flash_si_io3_oen = sp_vif.o_spi_flash_si_io3_oen;
         rsp_seq_item.i_spi_flash_si0 = sp_vif.i_spi_flash_si0; 
		 rsp_seq_item.i_spi_flash_si1 = sp_vif.i_spi_flash_si1; 
		 rsp_seq_item.i_spi_flash_si2 = sp_vif.i_spi_flash_si2 ; 
		 rsp_seq_item.i_spi_flash_si3 = sp_vif.i_spi_flash_si3;
         rsp_seq_item.spiclock = sp_vif.spiclock;
		 
		  @(negedge sp_vif.ahbclk);
		 rsp_seq_item.ahbrst = sp_vif.ahbrst ;         
         rsp_seq_item.i_hready = sp_vif.i_hready;      
         rsp_seq_item.i_hresp = sp_vif.i_hresp;       
         rsp_seq_item.o_hwrite = sp_vif.o_hwrite;     
         rsp_seq_item.o_htrans = sp_vif.o_htrans;      
         rsp_seq_item.i_hrdata = sp_vif.i_hrdata; 
         rsp_seq_item.o_haddr = sp_vif.o_haddr;  
         rsp_seq_item.o_hwdata = sp_vif.o_hwdata;
		 
	    rsp_seq_item.i_hreadyy= sp_vif.i_hreadyy;
		rsp_seq_item.i_hmastlock= sp_vif.i_hmastlock;
		rsp_seq_item.i_htrans= sp_vif.i_htrans;
		rsp_seq_item.i_hprot= sp_vif.i_hprot;
		rsp_seq_item.i_hburst= sp_vif.i_hburst;
		rsp_seq_item.i_hsize= sp_vif.i_hsize;
		rsp_seq_item.i_hwrite= sp_vif.i_hwrite;
		rsp_seq_item.i_haddr= sp_vif.i_haddr;
		rsp_seq_item.i_hwdata= sp_vif.i_hwdata;
		rsp_seq_item.i_hselx= sp_vif.i_hselx;
		rsp_seq_item.o_hreadyout= sp_vif.o_hreadyout;
		rsp_seq_item.o_hresp= sp_vif.o_hresp;
		rsp_seq_item.o_hrdata= sp_vif.o_hrdata;
 
         mon_ap.write(rsp_seq_item);
         `uvm_info("run_phase", rsp_seq_item.convert2string(), UVM_HIGH)
      end
   endtask
endclass
endpackage


