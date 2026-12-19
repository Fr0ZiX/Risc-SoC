// SPDX-FileCopyrightText: 2026 Fr0ZiX <fallenxrenorg@gmail.com>
// SPDX-License-Identifier: CERN-OHL-S-2.0
//
// This source code is licensed under the CERN Open Hardware Licence Version 2
// - Strongly Reciprocal (CERN-OHL-S-2.0) or any later version.
// You may obtain a copy of the License at https://gitlab.com/ohwr/project/cernohl/-/wikis/uploads/819d71bea3458f71fba6cf4fb0f2de6b/cern_ohl_s_v2.txt
`timescale 1ns / 1ps

import common_pkg::XLEN;
module top (
  input logic clk,
  input logic uart_rx,
  input logic rst,
  output logic led[3:0],
  output logic uart_tx,
  output logic sd_clk,
  inout wire sd_cmd, // двунаправленная линия команд
  inout wire [3:0] sd_dat, //4 двунаправленные линии данных
  output logic ddr4_ck_p, ddr4_ck_n //дифференциальный тактовый сигнал памяти
  
);
    coretop coretop0 (
    .clk(clk),
    .rst(rst)
    );
endmodule
