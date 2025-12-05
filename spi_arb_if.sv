interface spi_arb_if (
    input logic i_clk_spi_flash,  // Declare as input
    input logic ahbclk           // Declare as input
);
    parameter DATA_WIDTH = 32;
    parameter ADDR_WIDTH = 32;

    // SPI Signals
    logic i_rstn_spi_flash;       // SPI reset (active low)
    logic ahbrst;                 // AHB reset

    logic o_spi_flash_irq;      // IRQ output
 // ahb slave signals
       // AHB Slave Signals
    logic i_hreadyy;
    logic i_hmastlock;                // Master lock signal
    logic [1:0] i_htrans;             // AHB transaction type
    logic [3:0] i_hprot;              // AHB protection control
    logic [2:0] i_hburst;             // AHB burst type
    logic [2:0] i_hsize;              // AHB transfer size
    logic i_hwrite;                   // AHB write control
    logic [ADDR_WIDTH-1:0] i_haddr;   // AHB address for transaction
    logic [DATA_WIDTH-1:0] i_hwdata;  // AHB write data
    logic i_hselx;                    // AHB slave select
   logic                            o_hreadyout;              
  logic                            o_hresp;                       
  logic [DATA_WIDTH-1:0]           o_hrdata;       
logic o_spi_flash_csn; 
	
	
	 logic spiclock;
logic  o_spi_flash_clk_en; 
logic o_spi_flash_so0;   
  logic o_spi_flash_so1;     
  logic o_spi_flash_so2;     
  logic o_spi_flash_so3;     
  logic o_spi_flash_si_io0_oen;
  logic  o_spi_flash_si_io1_oen;
   logic o_spi_flash_si_io2_oen;
  logic  o_spi_flash_si_io3_oen;
  logic i_spi_flash_si0;
   logic i_spi_flash_si1;
   logic  i_spi_flash_si2 ; 
   logic   i_spi_flash_si3;
    // AHB Master Signals
  
    logic o_hwrite;                   // Write control signal
    logic [1:0] o_htrans;             // Transfer type
    logic [ADDR_WIDTH-1:0] o_haddr;   // Transfer address
    logic [DATA_WIDTH-1:0] o_hwdata;  // Write data
    logic i_hready;
    logic i_hresp; 
    logic [DATA_WIDTH-1:0] i_hrdata;
    // Modport Definitions
     modport DUT (
        input i_clk_spi_flash,ahbclk,ahbrst, i_rstn_spi_flash, i_hreadyy, i_hmastlock, i_htrans, i_hprot,
              i_hburst, i_hsize, i_hwrite, i_haddr, i_hwdata, i_hselx,
              i_hready, i_hresp, i_hrdata, i_spi_flash_si0, i_spi_flash_si1,
              i_spi_flash_si2, i_spi_flash_si3,
        output o_hresp, o_hrdata, o_hreadyout, o_hwrite, o_htrans,
               o_haddr, o_hwdata, o_spi_flash_irq, o_spi_flash_csn,o_spi_flash_clk_en,
               o_spi_flash_so0, o_spi_flash_so1, o_spi_flash_so2, o_spi_flash_so3,
               spiclock, o_spi_flash_si_io0_oen, o_spi_flash_si_io1_oen,
               o_spi_flash_si_io2_oen, o_spi_flash_si_io3_oen
    );

endinterface

