`timescale 1ns / 1ps

module ckks_audio_bram #(
    parameter DEPTH      = 40960,
    parameter ADDR_WIDTH = 16,
    parameter MEM_FILE   = "audio_hindi.mem"
)(
    input  wire                  clk,
    input  wire                  en,
    input  wire [ADDR_WIDTH-1:0] addr,
    output reg  signed [15:0]    X_out
);
    (* ram_style = "block" *) reg [15:0] audio_mem [0:DEPTH-1];

    initial begin
        $readmemh(MEM_FILE, audio_mem);
    end

    always @(posedge clk) begin
        if (en) begin
            X_out <= audio_mem[addr];
        end
    end
endmodule
