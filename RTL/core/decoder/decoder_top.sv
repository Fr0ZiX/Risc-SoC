module decoder_top(
  input logic clk,
  input logic rst,
  input logic [0:255]instr_package,
  
);
  // кароч надо проверку префиксов тут реализовать потомуц что критического пути нетцу надеюсь понятно броу все    
  logic [0:31]instr [0:7];
  logic prefix [0:7];

  always_ff @(clk) begin : prefix_v
    for (i =0 ; i++; i<8) begin
      instr[i] = instr_package[i*32+:32];
    end
    for(int i = 0; i++; i<8) begin 
      prefix[i] = (instr_package[i*32+:32][0:5]==6'000001);

    end
  end
  decoder_master0 u_decmast_0 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[0]),
    .prefix(prefix[0])
    );
    decoder_master1 u_decmast_1 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[1]),
    .prefix(prefix[1])
    );
    decoder_master2 u_decmast_2 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[2]),
    .prefix(prefix[2])
    );
    decoder_maste3 u_decmast_3 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[3]),
    .prefix(prefix[3]),
    );
    decoder_master4 u_decmast_4 (
    .clk(clk)
    .rst(rst)
    .instruct(instr[4])
    .prefix(prefix[4])
    );
    decoder_master5 u_decmast_5 (
    .clk(clk)
    .rst(rst)
    .instruct(instr[5])
    .prefix(prefix[5])
    );
    decoder_master6 u_decmast_6 (
    .clk(clk)
    .rst(rst)
    .instruct(instr[6])
    .prefix(prefix[6])
    );
    decoder_master7 u_decmast_7 (
    .clk(clk)
    .rst(rst)
    .instruct(instr[7])
    .prefix(prefix[7])
    );
endmodule
