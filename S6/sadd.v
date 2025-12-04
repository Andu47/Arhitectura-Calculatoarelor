module sadd ( //intrarea se face in mod serial (bit cu bit)
    input a, b,
    input clk, rst_b,
    output reg sum
);
    //numim cele 2 state-uri in care se poate afla automatul nostru (S0, S1)
    localparam noCarry = 1'b0; 
    localparam Carry = 1'b1; 

    reg state = noCarry;
    reg next_state;

    always @(*) begin //calculele astea vrem sa se faca la orice modificare a datelor de intrare
        if(state == noCarry) begin
            if (a & b) begin //daca adun 1 cu 1
                sum = 1'b0; //suma e 0
                next_state = Carry; //am Carry
            end
            else if (a | b) begin //daca adun 1 cu 0 (sau 0 cu 1)
                sum = 1'b1; //suma e 1
                next_state = noCarry; //nu am Carry 
            end
            else begin //daca adun 0 cu 0
                sum = 1'b0; //suma e 0
                next_state = noCarry; //nu am Carry
            end
        end
        else begin
            if (a & b) begin //1+1 + carry
                sum = 1'b1;
                next_state = Carry;
            end
            else if (a | b) begin //1+0 + carry
                sum = 1'b0;
                next_state = Carry;
            end
            else begin //0+0 + carry
                sum = 1'b1;
                next_state = noCarry;
            end
        end
    end

    always @(posedge clk, negedge rst_b) begin  //ce e aici se verifica doar daca avem rst_b (automatul nostru se reseteaza) sau front pozitiv la clk (automatul nostru se updateaza)  
        if(~rst_b) 
            state <= noCarry; //resetam la state initial
        else 
            state <= next_state; //updatam automatul
    end

endmodule