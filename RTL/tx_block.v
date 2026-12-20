`timescale 1ns / 1ps

module tx_block (
    input  wire i_clk,        
    input  wire i_rst,       
    input  wire i_tx_ena_n,  
    output wire o_serial_out, 
    output wire o_tx_done     
);

    reg [9:0] data_counter;   
    reg [9:0] shift_reg;      
    reg [3:0] bit_cnt;        

    assign o_serial_out = (!i_tx_ena_n) ? shift_reg[0] : 1'b0;
    assign o_tx_done    = (!i_tx_ena_n) && (bit_cnt == 4'd9);

    always @(posedge i_clk) begin
        if (i_rst) begin
            data_counter <= 10'd0;
            shift_reg    <= 10'd0;
            bit_cnt      <= 4'd0;
        end else if (!i_tx_ena_n) begin
            if (bit_cnt == 4'd9) begin
                bit_cnt      <= 4'd0;
                data_counter <= data_counter + 10'd1;
                shift_reg    <= data_counter + 10'd1;
            end else begin
                bit_cnt   <= bit_cnt + 4'd1;
                shift_reg <= {1'b0, shift_reg[9:1]};
            end
        end
    end

endmodule