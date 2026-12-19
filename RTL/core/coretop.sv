
// SPDX-FileCopyrightText: 2026 Fr0ZiX <fallenxrenorg@gmail.com>
// SPDX-License-Identifier: CERN-OHL-S-2.0
//
// This source code is licensed under the CERN Open Hardware Licence Version 2
// - Strongly Reciprocal (CERN-OHL-S-2.0) or any later version.
// You may obtain a copy of the License at https://gitlab.com/ohwr/project/cernohl/-/wikis/uploads/819d71bea3458f71fba6cf4fb0f2de6b/cern_ohl_s_v2.txt



`timescale 1ns / 1ps
module coretop(
    input clk,
    input rst
    );
    logic [255:0]instr_package;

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
