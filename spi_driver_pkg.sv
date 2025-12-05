
package spi_driver_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import spi_seq_item_pkg::*;
import spi_config_pkg::*;

class spi_driver extends uvm_driver #(spi_seq_item);
   `uvm_component_utils(spi_driver)

   virtual spi_arb_if sp_vif;
   spi_seq_item sp_stim_seq_item;

   function new(string name = "spi_driver", uvm_component parent = null);
      super.new(name, parent);
   endfunction


   task run_phase(uvm_phase phase);
      super.run_phase(phase);
      forever begin
         sp_stim_seq_item = spi_seq_item::type_id::create("sp_stim_seq_item");
         seq_item_port.get_next_item(sp_stim_seq_item);
		 ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
       inialize();   
	    sp_vif.i_hready = 1; 
		sp_vif.i_hresp =1;
		 $display("Testcase1");
     @(posedge sp_vif.i_clk_spi_flash); 

    start_transaction(4, 0, 4, 'hC0, 'hAAAABBBB, 0, 0, {2'b00,24'b01_01_01_01});

    repeat (200) begin
 @(posedge  sp_vif.i_clk_spi_flash); 
      sp_vif.i_spi_flash_si0 = $random; 
		 sp_vif.i_spi_flash_si1 =$random; 
		 sp_vif.i_spi_flash_si2 = $random ; 
		 sp_vif.i_spi_flash_si3 = $random;
    end
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	 $display("Testcase2");
     @(posedge sp_vif.i_clk_spi_flash); 
	 start_transaction(5, 0, 8, 'hC4, 'hADCAB2B1, 'h41, 0, {2'b01,24'b10_01_10_00_01});
   repeat (200) begin
 @(posedge  sp_vif.i_clk_spi_flash); 
      sp_vif.i_spi_flash_si0 = $random; 
		 sp_vif.i_spi_flash_si1 =$random; 
		 sp_vif.i_spi_flash_si2 = $random ; 
		 sp_vif.i_spi_flash_si3 = $random;
    end
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	 $display("Testcase3");
     @(posedge sp_vif.i_clk_spi_flash); 
	 start_transaction(8, 0, 16, 'hA4, 'hABA23B4B, 'h134BD562, 0, {2'b10,24'b10_01_10_10_01_10_00_01});
   repeat (200) begin
 @(posedge  sp_vif.i_clk_spi_flash); 
      sp_vif.i_spi_flash_si0 = $random; 
		 sp_vif.i_spi_flash_si1 =$random; 
		 sp_vif.i_spi_flash_si2 = $random ; 
		 sp_vif.i_spi_flash_si3 = $random;
    end
   
   /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	 $display("Testcase4");
     @(posedge sp_vif.i_clk_spi_flash); 
	 start_transaction(8, 0, 16, 'hA4, 'hAAAABBBB, 'h11BBDD22, 0, {2'b10,24'b10_01_10_10_01_10_00_01});
   repeat (200) begin
 @(posedge  sp_vif.i_clk_spi_flash); 
      sp_vif.i_spi_flash_si0 = $random; 
		 sp_vif.i_spi_flash_si1 =$random; 
		 sp_vif.i_spi_flash_si2 = $random ; 
		 sp_vif.i_spi_flash_si3 = $random;
    end
   
   /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	 $display("Testcase5");
     @(posedge sp_vif.i_clk_spi_flash); 
	 start_transaction(10, 0, 32, 'hA0, 'hAAAABBBB, 'h11BBDD22, 'hAAAA, {2'b10,24'b10_01_10_10_01_10_00_01});
   repeat (200) begin
 @(posedge  sp_vif.i_clk_spi_flash); 
      sp_vif.i_spi_flash_si0 = $random; 
		 sp_vif.i_spi_flash_si1 =$random; 
		 sp_vif.i_spi_flash_si2 = $random ; 
		 sp_vif.i_spi_flash_si3 = $random;
    end
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	 $display("Testcase6");
     @(posedge sp_vif.i_clk_spi_flash); 
	 start_transaction(12, 0, 64, 'hA0, 'hAAAABBBB, 'h11BBDD22, 'hAAAA3344,{2'b01,24'b10_01_10_10_01_10_00_01});
   repeat (200) begin
 @(posedge  sp_vif.i_clk_spi_flash); 
      sp_vif.i_spi_flash_si0 = $random; 
		 sp_vif.i_spi_flash_si1 =$random; 
		 sp_vif.i_spi_flash_si2 = $random ; 
		 sp_vif.i_spi_flash_si3 = $random;
    end
	#1000
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	 $display("Testcase7");
     @(posedge sp_vif.i_clk_spi_flash); 
	 start_transaction(12, 0,  1024, 'hA0, 'hAAAABBBB, 'h11BBDD22, 'hAAAA3344,{2'b10,24'b10_01_10_10_01_10_00_01});
   repeat (2000) begin
 @(posedge  sp_vif.i_clk_spi_flash); 
      sp_vif.i_spi_flash_si0 = $random; 
		 sp_vif.i_spi_flash_si1 =$random; 
		 sp_vif.i_spi_flash_si2 = $random ; 
		 sp_vif.i_spi_flash_si3 = $random;
    end
		#1000
	
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
         seq_item_port.item_done();
        
         `uvm_info("Driver", sp_stim_seq_item.convert2string_stimulus(), UVM_HIGH);
      end
   endtask

task inialize();
 
    sp_vif.i_rstn_spi_flash = 0;
    sp_vif.ahbrst = 0;
   
    sp_vif.i_spi_flash_si0 = 'bz;
    sp_vif.i_spi_flash_si1 = 'bz;
    sp_vif.i_spi_flash_si2 = 'bz;
    sp_vif.i_spi_flash_si3 = 'bz;
    sp_vif.i_haddr = 32'b0;
    sp_vif.i_hwrite = 0;
    sp_vif.i_hwdata = 32'b0;
    sp_vif.i_hselx = 0;
    #20;
    sp_vif.i_rstn_spi_flash = 1; 
    sp_vif.ahbrst = 1;
   sp_vif.i_hreadyy =1;
   sp_vif.i_hmastlock = 'b0 ;               
sp_vif.i_htrans = 'b1;                       
sp_vif.i_hprot = 'b0011;                       
sp_vif.i_hburst = 'b000;                     
sp_vif.i_hsize = 'b010 ;            

  endtask
///////////////////////////////////////////
task start_transaction (input [3:0] command_count , input [23:0] write_data_count, input [23:0] read_data_count,input [31:0] dma_start_address,
input [31:0]  cmd_buffer1 , input [31:0]  cmd_buffer2 ,input [31:0] cmd_buffer3 , input [25:0] mux_mode);

logic [31:0] address;
   begin
     address=0;
   @(posedge  sp_vif.ahbclk); 
      sp_vif.i_haddr= 'h0;
      sp_vif.i_hselx='b1;
	   sp_vif.i_hwrite='b1;
    
      @(posedge  sp_vif.ahbclk); 
	   sp_vif.i_hwdata=command_count;
      sp_vif.i_haddr=  sp_vif.i_haddr+ 4;
      
      @(posedge  sp_vif.ahbclk); 
	  sp_vif.i_hwdata=write_data_count;
      sp_vif.i_haddr=  sp_vif.i_haddr+ 4;
     
       @(posedge  sp_vif.ahbclk); 
	   sp_vif.i_hwdata=read_data_count;
     sp_vif.i_haddr=  sp_vif.i_haddr+ 4;
     
        @(posedge  sp_vif.ahbclk); 
		 sp_vif.i_hwdata=dma_start_address;
      sp_vif.i_haddr= sp_vif.i_haddr+ 4;
     
        @(posedge sp_vif.ahbclk); 
		 sp_vif.i_hwdata=cmd_buffer1;
     sp_vif.i_haddr= sp_vif.i_haddr+ 4;
  
          @(posedge sp_vif.ahbclk); 
		     sp_vif.i_hwdata=cmd_buffer2;
     sp_vif.i_haddr= sp_vif.i_haddr+ 4;
     
          @(posedge sp_vif.ahbclk); 
		  sp_vif.i_hwdata=cmd_buffer3;
     sp_vif.i_haddr= sp_vif.i_haddr+ 4;
    
          @(posedge sp_vif.ahbclk); 
		   sp_vif.i_hwdata=mux_mode;
     sp_vif.i_haddr= sp_vif.i_haddr+ 4;
     
          @(posedge sp_vif.ahbclk);
		  sp_vif.i_hwdata=0;
		  @(posedge sp_vif.ahbclk);
          @(posedge sp_vif.ahbclk);
     sp_vif.i_hwdata=1 ; 
     @(posedge sp_vif.ahbclk); 
       sp_vif.i_hselx='b0;
     
  ///////

 end
 endtask


endclass
endpackage

