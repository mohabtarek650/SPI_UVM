import uvm_pkg::*; 
`include "uvm_macros.svh"
import spi_test_pkg::*; 

module spi_top ();

bit i_clk_spi_flash ;
bit ahbclk ;
initial begin
       i_clk_spi_flash = 0;
        forever begin 
            #10 i_clk_spi_flash = ~i_clk_spi_flash;
        end
   end
	initial begin
	ahbclk = 0;
      forever begin 
           #5 ahbclk = ~ahbclk;
        end
   end

    spi_arb_if sp_inter(i_clk_spi_flash,ahbclk);
   // bind spi SVA spi_inst(inter);
    Top_Module dut1(sp_inter);   

initial begin 
uvm_config_db#(virtual spi_arb_if)::set(null,"uvm_test_top","spi_IF",sp_inter);

run_test("spi_test");
end
	
endmodule


