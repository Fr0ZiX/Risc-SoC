module decoder_top(
    input logic clk,
    input logic rst,
    input logic [0:255]instr_package
    
    );
    // кароч надо проверку префиксов тут реализовать потомуц что критического пути нетцу надеюсь понятно броу все
    logic [0:31]instr [0:7];
    logic [0:7]prefix;
    logic [0:25]prefix_word [0:7];

    always_comb begin
        for (i =0 ; i<8; i++) begin
            instr[i] = instr_package[i*32+:32];
            prefix[i] = (instr_package[i*32+:32][0:5]==6'b000001);
            case (prefix[i])
                1'b0 : ;
                1'b1 : prefix_word[i] <= instr[i][6:31];
                default: ;
            endcase
        end
    end
    always_ff @(posedge clk) begin : prefix_v
        ltn <= prefix[7];
        ltw <= prefix_word[7]
    end
    decoder_master0 u_decmast_0 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[0]),
    .prefix(ltn),
    .prefix_word(ltw)
    );
    decoder_master1 u_decmast_1 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[1]),
    .prefix(prefix[0]),
    .prefix_word(prefix_word[0])
    );
    decoder_master2 u_decmast_2 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[2]),
    .prefix(prefix[1]),
    .prefix_word(prefix_word[0])
    );
    decoder_master3 u_decmast_3 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[3]),
    .prefix(prefix[2]),
    .prefix_word(prefix_word[0])
    );
    decoder_master4 u_decmast_4 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[4]),
    .prefix(prefix[3]),
    .prefix_word(prefix_word[0])
    );
    decoder_master5 u_decmast_5 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[5]),
    .prefix(prefix[4]),
    .prefix_word(prefix_word[0])
    );
    decoder_master6 u_decmast_6 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[6]),
    .prefix(prefix[5]),
    .prefix_word(prefix_word[0])
    );
    decoder_master7 u_decmast_7 (
    .clk(clk),
    .rst(rst),
    .instruct(instr[7]),
    .prefix(prefix[6]),
    .prefix_word(prefix_word[0])
    );
endmodule
