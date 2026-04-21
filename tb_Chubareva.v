module tb_mux8_to_1_4bit;
    reg [3:0] D0, D1, D2, D3, D4, D5, D6, D7;
    reg [2:0] S;
    wire [3:0] Y;
    mux8_to_1_4bit uut (
        .D0(D0), .D1(D1), .D2(D2), .D3(D3),
        .D4(D4), .D5(D5), .D6(D6), .D7(D7),
        .S(S),
        .Y(Y)
    );
    initial begin
        $monitor("Time = %0t | S = %b | Y = %b", $time, S, Y);
        D0 = 4'b0000; 
        D1 = 4'b0001; 
        D2 = 4'b0010; 
        D3 = 4'b0011;
        D4 = 4'b0100; 
        D5 = 4'b0101; 
        D6 = 4'b0110; 
        D7 = 4'b0111;
        S = 3'b000; #10;
        S = 3'b001; #10;
        S = 3'b010; #10;
        S = 3'b011; #10;
        S = 3'b100; #10;
        S = 3'b101; #10;
        S = 3'b110; #10;
        S = 3'b111; #10;
        $finish;
    end
endmodule