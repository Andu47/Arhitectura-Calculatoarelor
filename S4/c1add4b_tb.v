module c1add4b_tb;
  reg [3:0] x, y;
  reg ci;
  wire [3:0] z;

  // Instantiem modulul tau
  c1_add4b dut (
    .x(x), .y(y), .ci(ci), .z(z)
  );

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
    
    // --- TEST 1: Adunare Simpla (Fara bucla) ---
    // 2 + 3 = 5
    // 0010 + 0011 = 0101
    ci = 0;
    x = 4'b0010; // +2
    y = 4'b0011; // +3
    #10;
    $display("Test 1 (+):  %b (%d) + %b (%d) = %b (Asteptat: 0101)", x, x, y, y, z);

    // --- TEST 2: Adunare cu Bucla (End Around Carry) ---
    // (-2) + (-3) = (-5)
    // In C1:
    // +2 = 0010 -> Inversat (-2) = 1101
    // +3 = 0011 -> Inversat (-3) = 1100
    // Calcul intern: 1101 + 1100 = 11001 -> Carry cade si se intoarce -> 1001 + 1 = 1010
    // Rezultat asteptat: 1010 (care inseamna -5 in C1)
    
    x = 4'b1101; // -2
    y = 4'b1100; // -3
    #10;
    $display("Test 2 (-):  %b + %b = %b (Asteptat: 1010)", x, y, z);

    // --- TEST 3: Zero Negativ + Zero Negativ ---
    // In C1, 1111 este "-0". 
    // (-0) + (-0) trebuie sa dea tot (-0)
    x = 4'b1111;
    y = 4'b1111;
    #10;
    $display("Test 3 (0):  %b + %b = %b (Asteptat: 1111)", x, y, z);
    
    $finish;
  end
endmodule