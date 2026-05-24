`timescale 1ns / 1ps



module uart_rx(
input clk,reset,rx,
   output reg [7:0] veri_cik,
   output reg rx_bitti //ai ekledi verinin basari ile alindini bildiriyo
    
    

    );
    
localparam s_idle  = 2'b00,
               s_start = 2'b01,
               s_data  = 2'b10,
               s_stop  = 2'b11;
              
    localparam baud_limit = 868;
    localparam half_baud = 434;      //ai ekledi  orta noktadan örnekleme için yarım bit süresi diyo
    
               reg [1:0] state;
               reg [16:0] baud_sayac;
               reg [2:0] bit_sayac;
               reg [7:0] shift_reg;
   always @(posedge clk or posedge reset) begin
        if (reset) begin
            state        <= s_idle;
            baud_sayac   <= 0;
            bit_sayac    <= 0;
            shift_reg    <= 0;
            veri_cik  <= 0;
            rx_bitti <=0;//ai ekledi
            
            end
            else begin//ai ekledi
            rx_bitti<=0;//ao ekledi
   case (state)
                s_idle: begin
                    baud_sayac <= 0;
                    bit_sayac  <= 0;
                    
                    if (rx == 1'b0) begin
                        state <= s_start;
                    end 
                    end
                    s_start: begin
                    if(baud_sayac<half_baud)begin
                    baud_sayac<= baud_sayac+1;
                   end
                   else begin
                   baud_sayac<=0;
                    if (rx == 1'b0) begin
                            state <= s_data;
                            end
                            else begin
                            state<=s_idle;
                            
                            end
                            end
                            end
                            s_data:begin
                            if(baud_sayac<baud_limit)begin
                            baud_sayac<=baud_sayac+1;
                            end
                            else begin
                            baud_sayac<=0;
                            
                            shift_reg  <= {rx, shift_reg[7:1]};
                            if (bit_sayac < 7) begin
                            bit_sayac <= bit_sayac + 1; 
                            end else begin
                            bit_sayac <= 0;
                            state     <= s_stop;
                            end
                            end
                             end
                            s_stop: begin
                            if(baud_sayac<baud_limit)begin
                            baud_sayac<=baud_sayac+1;
                            end
                            else begin
                            baud_sayac  <= 0;
                            if(rx==1'b1)begin
                            
                            veri_cik <= shift_reg; 
                            rx_bitti<=1'b1;
                     
                            state       <= s_idle;
                            end
                end
                end
                
                
                           default: state <= s_idle;
            endcase
        end
        end
    
endmodule
