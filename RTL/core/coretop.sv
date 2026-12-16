`timescale 1ns / 1ps
// SPDX-FileCopyrightText: 2026 Fr0ZiX <fallenxrenorg@gmail.com>
// SPDX-License-Identifier: CERN-OHL-S-2.0
//
// This source code is licensed under the CERN Open Hardware Licence Version 2
// - Strongly Reciprocal (CERN-OHL-S-2.0) or any later version.
// You may obtain a copy of the License at https://gitlab.com/ohwr/project/cernohl/-/wikis/uploads/819d71bea3458f71fba6cf4fb0f2de6b/cern_ohl_s_v2.txt

//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/09/2026 08:01:32 PM
// Design Name: 
// Module Name: coretop
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module coretop(
    input clk,
    input rst
    );
    logic [0:255]instr_package;

    decoder_top u_decT (
    .clk(clk),
    .rst(rst),
    .instr_package(instr_package)
    );
    reg_file u_reg_fileGPR(.clk(clk),
    .rst(rst)
    );
    register_file u_register_fileGPR(
        .clk(clk),
        .rst(rst)
    );
endmodule
