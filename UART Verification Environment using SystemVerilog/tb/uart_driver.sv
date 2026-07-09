class uart_driver;

    // Mailbox to receive transactions from Generator
    mailbox mbx;

    // Virtual Interface
    virtual uart_if.DRIVER vif;

    // Transaction Handle
    uart_transaction tr;

    //----------------------------------------------------------
    // Constructor
    //----------------------------------------------------------
    function new(
        mailbox mbx,
        virtual uart_if.DRIVER vif
    );

        this.mbx = mbx;
        this.vif = vif;

    endfunction

    //----------------------------------------------------------
    // Driver Task
    //----------------------------------------------------------
    task run();

        // Initialize DUT inputs
        vif.tx_start <= 1'b0;
        vif.data_in  <= 8'd0;

        forever
        begin

            // Get transaction from Generator
            mbx.get(tr);

            // Wait until UART is free
            wait(vif.tx_busy == 1'b0);

            // Apply input data
            vif.data_in <= tr.data;

            // Wait for next clock edge
            @(posedge vif.clk);

            // Generate tx_start pulse
            vif.tx_start <= 1'b1;

            @(posedge vif.clk);

            // Deassert tx_start
            vif.tx_start <= 1'b0;

            // Wait until transmission completes
            wait(vif.tx_busy == 1'b0);

            $display("-----------------------------------------");
            $display("[DRIVER] Transaction Sent");
            tr.display();
            $display("-----------------------------------------");

        end

    endtask

endclass