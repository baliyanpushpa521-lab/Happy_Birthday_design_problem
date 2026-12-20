`timescale 1ns / 1ps

module tb_happy_birthday;

    reg         i_clk;
    reg         i_rst;
    reg         i_tx_ena_n;
    wire [27:0] o_hit_count;
    wire        o_hit_count_valid;
    top_happy_birthday #(
        .TARGET_MONTH (4'd2),
        .TARGET_DATE  (5'd27),
        .CLK_FREQ_HZ  (10000),
        .NUM_DIG      (4)
    ) dut (
        .i_clk             (i_clk),
        .i_rst             (i_rst),
        .i_tx_ena_n        (i_tx_ena_n),
        .o_hit_count       (o_hit_count),
        .o_hit_count_valid (o_hit_count_valid)
    );

    initial i_clk = 1'b0;
    always #50000 i_clk = ~i_clk;

    initial begin
        $dumpfile("happy_birthday.vcd");
        $dumpvars(0, tb_happy_birthday);

        i_rst      = 1'b1;
        i_tx_ena_n = 1'b1;
        repeat (5) @(posedge i_clk);

        i_rst      = 1'b0;
        i_tx_ena_n = 1'b0;

        repeat (20500) begin
            @(posedge i_clk);
            if (o_hit_count_valid) begin
                $display("Time=%0t ns | Valid Display Update | Latched Hits=%0d | 7-Seg=%b",
                         $time, dut.u_rx.latched_hits, o_hit_count);
            end
        end

        $display("Simulation finished.");
        $finish;
    end

endmodule