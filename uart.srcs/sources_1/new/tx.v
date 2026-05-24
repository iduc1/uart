`timescale 1ns / 1ps



module uart_tx(

    input clk,
    input reset,
    input [7:0] veri_gonder,
    input baslat,
   
    output reg tx,
    output hazir
);

    localparam s_idle = 0, s_start = 1, s_data = 2, s_stop = 3;

    reg [1:0] state, next_state;
   
    
    reg [16:0] baud_sayac; 
    

    reg [2:0] bit_sayac;
    
    
    reg [7:0] shift_reg;

assign hazir = (state == s_idle);




always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= s_idle;
        baud_sayac <= 0;
        bit_sayac <= 0;
        tx <= 1;
    end 
    else begin
        case (state)
            s_idle: begin
                tx <= 1;
                baud_sayac <= 0;
                bit_sayac <= 0;
                if (baslat) begin
                    state <= s_start;
                    shift_reg <= veri_gonder;
                end
            end

            s_start: begin
                tx <= 0; 
                if (baud_sayac < 115200) 
                baud_sayac <= baud_sayac + 1;
                else begin
                   baud_sayac <= 0;
                   state <= s_data;
                end
            end

            s_data: begin
               tx <= shift_reg[0]; 
              if (baud_sayac < 115200) begin
                   baud_sayac <= baud_sayac + 1;
                   end else begin
                      baud_sayac <= 0;
                  shift_reg <= shift_reg >> 1; 
                   bit_sayac <= bit_sayac + 1;
                   if (bit_sayac == 7) state <= s_stop;
                end
           end
            s_stop: begin
                tx <= 1; 
               if (baud_sayac < 115200) 
               baud_sayac <= baud_sayac + 1;
                else state <= s_idle;
            end
        endcase
    end
end
endmodule
