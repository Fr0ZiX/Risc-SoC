// SPDX-FileCopyrightText: 2026 Fr0ZiX <fallenxrenorg@gmail.com>
//
// SPDX-License-Identifier: CERN-OHL-S-2.0
//
// This source code is licensed under the CERN Open Hardware Licence Version 2
// - Strongly Reciprocal (CERN-OHL-S-2.0) or any later version.
// You may obtain a copy of the License at https://gitlab.com/ohwr/project/cernohl/-/wikis/uploads/819d71bea3458f71fba6cf4fb0f2de6b/cern_ohl_s_v2.txt

module decoder_master0(
  input logic clk,
  input logic rst,
  input logic prefix,
  input logic [0:31]instruct,
  output logic reverse_switch
);
  logic [0:5]opcode;
  assign opcode = [0:5]instruct;
  always_ff @(posedge clk) begin : blockName
      case (opcode)
        6'b000000: begin
          null;
        end
        6'b000001: begin
         null;
        end
        6'b000010: begin
          
        end
        
      default : 
    endcase
  end
  
  
  
endmodule
