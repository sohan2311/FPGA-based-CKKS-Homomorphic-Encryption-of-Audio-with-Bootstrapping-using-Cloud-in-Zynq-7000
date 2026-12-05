`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_poly_mem64
// Description: 1024 x 64-bit Block RAM for CKKS Polynomials (P = (B, A), K_eval, Buffers)
//////////////////////////////////////////////////////////////////////////////////
module ckks_poly_mem64 #(
    parameter DEPTH    = 1024,
    parameter ADDR_W   = 10,
    parameter MEM_FILE = ""
)(
    input  wire              clk,
    input  wire              we,
    input  wire [ADDR_W-1:0] addr,
    input  wire [63:0]       din,
    output reg  [63:0]       dout
);
    (* ram_style = "block" *) reg [63:0] mem [0:DEPTH-1];

    integer idx;
    initial begin
        if (MEM_FILE != "") begin
            $readmemh(MEM_FILE, mem);
        end else begin
            for (idx = 0; idx < DEPTH; idx = idx + 1) begin
                mem[idx] = 64'd0;
            end
        end
    end

    always @(posedge clk) begin
        if (we)
            mem[addr] <= din;
        dout <= mem[addr];
    end
endmodule
