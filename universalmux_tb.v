module universalmux_tb;

parameter width = 4;
parameter n_input = 8;

reg [(n_input*width)-1:0] I;
reg [$clog2(n_input)-1:0] S;
wire [width-1:0] Y;
integer k;

universalmux #(width,n_input) dut(I,S,Y);

initial begin 
    $dumpfile("universalmux.vcd");
    $dumpvars(0,universalmux_tb);

    I[3:0] = 4'b1111;
    I[7:4] = 4'b1001; 
    I[11:8] = 4'b1010; 
    I[15:12] = 4'b0011; 
    I[19:16] = 4'b0100; 
    I[23:20] = 4'b0101; 
    I[27:24] = 4'b0110; 
    I[31:28] = 4'b0111; 
end

initial begin 
    for(k=0;k<n_input;k=k+1) begin 
        S = k;
        #10;
    end
    
    $finish;
end

initial begin 
    $monitor("time=%t I=%h S=%b Y=%h",$time,I,S,Y);
end

endmodule

