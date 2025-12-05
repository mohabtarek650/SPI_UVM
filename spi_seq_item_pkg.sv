package spi_seq_item_pkg;

import uvm_pkg::*;
`include "uvm_macros.svh"

class spi_seq_item extends uvm_sequence_item;
`uvm_object_utils(spi_seq_item)

parameter DATA_WIDTH = 32;
parameter ADDR_WIDTH = 32;
///////////// left side ///////////////////////
  rand bit i_rstn_spi_flash;    
  rand bit ahbrst;               
  bit o_spi_flash_irq;     
  
  rand bit             i_hreadyy;
  rand bit             i_hmastlock;     //          
  rand bit             i_htrans;         //              
  rand bit  [3:0]      i_hprot;     //                  
  rand bit  [2:0]      i_hburst;    //                 
  rand bit  [2:0]      i_hsize;     //                  
  bit                       i_hwrite;                      
  bit  [ADDR_WIDTH-1:0]     i_haddr;                        
  bit  [DATA_WIDTH-1:0]     i_hwdata;                        
  bit                       i_hselx; 
	   
  bit o_spi_flash_csn;      
  bit o_spi_flash_so0;      
  bit o_spi_flash_so1;     
  bit o_spi_flash_so2;     
  bit o_spi_flash_so3;      
  bit o_spi_flash_si_io0_oen;
  bit o_spi_flash_si_io1_oen;
  bit o_spi_flash_si_io2_oen;
  bit o_spi_flash_si_io3_oen;
  bit spiclock;
  rand bit i_spi_flash_si0, i_spi_flash_si1, i_spi_flash_si2 , i_spi_flash_si3;
  rand bit                       i_hready;       
  rand bit                       i_hresp;     
  rand bit [DATA_WIDTH-1:0]      i_hrdata; 
  bit                            o_hreadyout;              
  bit                            o_hresp;                       
  bit [DATA_WIDTH-1:0]           o_hrdata;                       
  bit                            o_hwrite;       
  bit                            o_htrans;       
  bit [ADDR_WIDTH-1:0]           o_haddr;  
  bit [DATA_WIDTH-1:0]           o_hwdata;


function new(string name ="spi_seq_item");
super.new(name);
endfunction


function string convert2string();
    return $sformatf("%s i_rstn_spi_flash = 0b%0b, ahbrst = 0b%0b, o_spi_flash_irq = 0b%0b,i_hready = 0b%0b, i_hresp = 0b%0b, i_hrdata = 0b%0b, o_hwrite = 0b%0b, o_htrans = 0b%0b, o_haddr = 0b%0b, o_hwdata = 0b%0b", 
        super.convert2string(), i_rstn_spi_flash, ahbrst, o_spi_flash_irq, i_hready, i_hresp, i_hrdata, o_hwrite, o_htrans, o_haddr, o_hwdata);
endfunction

function string convert2string_stimulus();
    return $sformatf("i_rstn_spi_flash = 0b%0b, ahbrst = 0b%0b, o_spi_flash_irq = 0b%0b, i_hready = 0b%0b, i_hresp = 0b%0b, i_hrdata = 0b%0b, o_hwrite = 0b%0b, o_htrans = 0b%0b, o_haddr = 0b%0b, o_hwdata = 0b%0b", 
        i_rstn_spi_flash, ahbrst, o_spi_flash_irq, i_hready, i_hresp, i_hrdata, o_hwrite, o_htrans,o_haddr, o_hwdata);
endfunction

////////////////////////////////

constraint trans {
i_rstn_spi_flash dist {0:=2 , 1:=98};
ahbrst dist {0:=2 , 1:=98};
i_hready == 'b1; 
i_hreadyy == 'b1;   
i_hresp == 0;
i_hmastlock == 'b0 ;               
i_htrans == 'b1;                       
i_hprot == 'b0011;                       
i_hburst == 'b000;                     
i_hsize == 'b010 ;                    
       
  i_spi_flash_si0 dist {0:=30 , 1:=70};
i_spi_flash_si1 dist {0:=30 , 1:=70};
i_spi_flash_si2 dist {0:=30 , 1:=70};
i_spi_flash_si3 dist {0:=30 , 1:=70};                  
}
endclass

endpackage
