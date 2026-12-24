module universalmux #(
    parameter width = 4,
    parameter n_input = 8
)
(
    input [(n_input*width)-1:0] I,
    input [$clog2(n_input)-1:0] S,
    output reg [width-1:0] Y
);

integer i,j;

always@(*) begin 
    Y = {width{1'b0}};

    for(i=0;i<n_input;i=i+1) begin 
        if(S==i) begin 
            for(j=0;j<width;j=j+1) begin 
                Y[j] = I[(width*i)+j];
            end
        end
    end
end

endmodule

