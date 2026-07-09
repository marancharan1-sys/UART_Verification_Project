`timescale 1ns/1ps

module top;

    // 1. Instantiate the interface
    uart_if intf();

    // 2. Instantiate the DUT
   uart_tx dut(

    .clk( intf.clk ),
    .rst( intf.rst ),
    .tx_start( intf.tx_start ),
    .data_in( intf.data_in ),

    .tx( intf.tx ),
    .tx_busy( intf.tx_busy )

);

    // 3. Declare the test object
    test t;

    // 4. Clock generation
    initial begin
        // Generate a periodic clock
        intf.clk = 0;
        forever #10 intf.clk = ~intf.clk;
    end

    // 5. Reset generation
    initial begin
        // Assert reset
        // Wait a few clock cycles
        // Deassert reset
        intf.rst = 1;
        repeat(5) @(posedge intf.clk);
        intf.rst = 0;

    end

    // 6. Start the test
    initial begin
        t = new(intf);
        wait(intf.rst == 0);
        t.run();
    end

endmodule