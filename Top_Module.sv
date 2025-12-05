module Top_Module(spi_arb_if.DUT sp_inter);
  
// ahb master signals
     logic i_ready;              
     logic [31:0] o_addr;
    logic [31:0] o_wr_data;
    logic  o_rd0_wr1;
    logic o_valid;
	
       logic  [31:0] i_address;
      logic           i_rd0_wr1;
       logic  [31:0]  i_wr_data;
       logic           I_valid;
       logic  [31:0]  o_rd_data;
       logic          o_rd_valid;
       logic          o_ready;
   
   


// internal registers 
    logic [31:0] reg_0C ;      // DMA address
    logic [3:0] reg_00;          // Command count
    logic [23:0] reg_04;         // Data count to be read 
    logic [23:0] reg_08;         // Data count to be read 
    logic [25:0] reg_1C;         // Mux mode
     logic [31:0] reg_10;         // Command buffer 1
     logic [31:0] reg_14;         // Command buffer 2
     logic [31:0] reg_18;         // Command buffer 3
     logic reg_20;                // Transaction start bit
   logic reg_24;
  



  

    // Internal FIFO signals
    logic fifo_full, fifo_empty;
    logic [31:0] fifo_rdata, fifo_wdata;
    logic fifo_read_enable, fifo_write_enable;

    // Instantiate Async FIFO
    Async_fifo #(
        .D_SIZE(32),
        .F_DEPTH(64),
        .P_SIZE(7)
    ) u_async_fifo (
        .i_w_clk(sp_inter.i_clk_spi_flash),
        .i_w_rstn(sp_inter.i_rstn_spi_flash),
        .i_w_inc(fifo_write_enable),
        .i_r_clk(sp_inter.ahbclk),
        .i_r_rstn(sp_inter.ahbrst),
        .i_r_inc(fifo_read_enable),
        .i_w_data(fifo_wdata),
        .o_r_data(fifo_rdata),
        .o_full(fifo_full),
        .o_empty(fifo_empty)
    );

    // Instantiate SPI FSM
    SPI_FSM u_spi_fsm (
        .i_clk_spi_flash(sp_inter.i_clk_spi_flash),
        .i_rstn_spi_flash(sp_inter.i_rstn_spi_flash),
        //
 
        
        .reg_0C(reg_0C),
        .reg_04(reg_04),
        .reg_00(reg_00),
        .reg_08(reg_08),
        .reg_1C(reg_1C),
        .reg_10(reg_10),
        .reg_14(reg_14),
        .reg_18(reg_18),
        .reg_20(reg_20),
        .reg_24(reg_24),
        .o_spi_flash_irq(sp_inter.o_spi_flash_irq),
        .o_spi_flash_csn(sp_inter.o_spi_flash_csn),
        .o_spi_flash_so0(sp_inter.o_spi_flash_so0),
        .o_spi_flash_so1(sp_inter.o_spi_flash_so1),
        .o_spi_flash_so2(sp_inter.o_spi_flash_so2),
        .o_spi_flash_so3(sp_inter.o_spi_flash_so3),
        .o_spi_flash_si_io0_oen(sp_inter.o_spi_flash_si_io0_oen),
        .o_spi_flash_si_io1_oen(sp_inter.o_spi_flash_si_io1_oen),
        .o_spi_flash_si_io2_oen(sp_inter.o_spi_flash_si_io2_oen),
        .o_spi_flash_si_io3_oen(sp_inter.o_spi_flash_si_io3_oen),
        .empty(fifo_empty),
        .rdata(fifo_rdata),
        .renable(fifo_read_enable),
        .fifo_write_enable(fifo_write_enable),
        .fifo_full(fifo_full),
        .wdata(fifo_wdata),
        .o_addr(o_addr),
        .o_wr_data( o_wr_data),
        .o_rd0_wr1(o_rd0_wr1),
        .o_valid(o_valid),
        
        .i_spi_flash_si0(sp_inter.i_spi_flash_si0),   
        .i_spi_flash_si1(sp_inter.i_spi_flash_si1),    
        .i_spi_flash_si2(sp_inter.i_spi_flash_si2),
        .i_spi_flash_si3(sp_inter.i_spi_flash_si3),
        .o_spi_flash_clk_en(sp_inter.o_spi_flash_clk_en),
        .ahbclk(sp_inter.ahbclk),
        .ahbrst(sp_inter.ahbrst),
        .i_ready(i_ready)
       
       
        
    );
        reg_file u_reg_file (
        .i_clk_ahb(sp_inter.ahbclk),
        .i_address(i_address),
        .i_rd0_wr1(i_rd0_wr1),
        .i_wr_data(i_wr_data),
        .I_valid(I_valid),
        .o_rd_data(o_rd_data),
        .o_rd_valid(o_rd_valid),
        .o_ready(o_ready),
        .reg_24(reg_24),
        .reg_00(reg_00),
        .reg_04(reg_04),
        .reg_08(reg_08),
        .reg_0C(reg_0C),
        .reg_1C(reg_1C),
        .reg_10(reg_10),
        .reg_14(reg_14),
        .reg_18(reg_18),
        .reg_20(reg_20)
    );
 

 
 
 AHB_master #(.DATA_WIDTH(32), .ADDR_WIDTH(32)) u_ahb_master (
    .i_wr_data(o_wr_data),
    .i_addr(o_addr),
    .i_rstn_ahb(sp_inter.ahbrst),
    .i_clk_ahb(sp_inter.ahbclk),
    .i_valid(o_valid),
    .i_rd0_wr1(o_rd0_wr1),
    .o_ready(i_ready),

    // Right side AHB interface
    .o_hwdata(sp_inter.o_hwdata),
    .o_haddr(sp_inter.o_haddr),
    .o_hwrite(sp_inter.o_hwrite),
    .o_htrans(sp_inter.o_htrans),
    .i_hrdata(sp_inter.i_hrdata),
    .i_hresp(sp_inter.i_hresp),
    .i_hready(sp_inter.i_hready)
);


  
  
    
     // Instantiate AHB Slave
    ahb_slave #(
        .DATA_WIDTH(32),
        .ADDR_WIDTH(32)
    ) u_ahb_slave (
        .i_clk_ahb(sp_inter.ahbclk),
        .i_rstn_ahb(sp_inter.ahbrst),
        .i_hready(sp_inter.i_hreadyy),
        .i_hmastlock(sp_inter.i_hmastlock),
        .i_htrans(sp_inter.i_htrans),
        .i_hprot(sp_inter.i_hprot),
        .i_hburst(sp_inter.i_hburst),
        .i_hsize(sp_inter.i_hsize),
        .i_hwrite(sp_inter.i_hwrite),
        .i_haddr(sp_inter.i_haddr),
        .i_hwdata(sp_inter.i_hwdata),
        .i_hselx(sp_inter.i_hselx),
        .o_hreadyout(sp_inter.o_hreadyout),
        .o_hresp(sp_inter.o_hresp),
        .o_hrdata(sp_inter.o_hrdata),
        .i_ready( o_ready),
        .i_rd_valid(o_rd_valid),
        .i_rd_data(o_rd_data),
        .o_valid(I_valid),
        .o_rd0_wr1(i_rd0_wr1),
        .o_wr_data(i_wr_data),
        .o_addr(i_address)
    );
            
    

    
    
endmodule
