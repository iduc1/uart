`timescale 1ns / 1ps

module uart_rx_tb();

    // ---------------------------------------------------------
     wire [7:0] veri_cikisi;
     
    reg clk;
   reg reset;
   reg rx;
   wire rx_bitti;
   
   
   uart_rx uut( 
   .rx(rx),
   .rx_bitti(rx_bitti),
   .reset(reset),
   .clk(clk),
   .veri_cik(veri_cikisi)
   
   );
    always begin 
    #5 clk = ~clk;
    end
    
    
    initial begin
     
        clk=0;
        rx=1;
        reset=1;
        #100;
        reset=0;
        #20;
        
      

         rx = 0;
          #8680; // 1 bit süresi kadar bekle
        rx=1;
        #8680; 
        rx=0;
        #8680;
        rx=0;
        #8680; 
        rx=0;
        #8680; 
        rx=0;
        #8680; 
        rx=0;
        #8680; 
        rx=1;
        #8680;  
   rx=0;
   #8680;
   
   rx=1;
   #8680;



     
        #2000;
        $display("Simulasyon basariyla bitti! veri_cikisi kontrol edin.");
        $finish;
    end

endmodule