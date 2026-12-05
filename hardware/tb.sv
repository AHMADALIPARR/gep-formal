// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (C) 2026 AHMADALIPARR
`timescale 1ns/1ps
module tb;
  logic clk=0, rst_n=0, start=0, done;
  logic [127:0] pt, key, ct;
  aes_custom_top dut(.clk(clk),.rst_n(rst_n),.start(start),.plaintext(pt),.key(key),.ciphertext(ct),.done(done));
  always #5 clk = ~clk;
  initial begin
    pt  = 128'h00112233445566778899aabbccddeeff;
    key = 128'h000102030405060708090a0b0c0d0e0f;
    repeat(2) @(posedge clk); rst_n = 1;
    @(posedge clk); start = 1;
    @(posedge clk); start = 0;
    wait(done); @(posedge clk);
    $display("CT=%032x", ct);
    if (ct === 128'h6fbe316b1bbd0395e6308b3dca51edb4) $display("MATCH");
    else $display("MISMATCH expected 6fbe316b1bbd0395e6308b3dca51edb4");
    $finish;
  end
endmodule
