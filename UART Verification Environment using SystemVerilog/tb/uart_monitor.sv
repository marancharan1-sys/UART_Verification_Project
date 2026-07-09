class uart_monitor;

    //----------------------------------------------------------
    // Parameters
    //----------------------------------------------------------
    parameter int BAUD_DIV       = 5207;
    parameter bit PARITY_ENABLE  = 1'b1;

    //----------------------------------------------------------
    // Components
    //----------------------------------------------------------
    mailbox mbx;
    uart_transaction tr;
    virtual uart_if.MONITOR vif;

    //----------------------------------------------------------
    // Constructor
    //----------------------------------------------------------
    function new(
        mailbox mbx,
        virtual uart_if.MONITOR vif
    );
        this.mbx = mbx;
        this.vif = vif;
    endfunction

    //----------------------------------------------------------
    // Monitor Task
    //----------------------------------------------------------
    task run();

        forever
        begin

            // Wait until START bit arrives
            @(negedge vif.tx);

            // Create a new transaction
            tr = new();

            // Wait one baud period to reach DATA bit 0
            repeat (BAUD_DIV)
                @(posedge vif.clk);

            // Receive 8 data bits
            for(int i = 0; i < 8; i++)
            begin

                tr.data[i] = vif.tx;

                if(i != 7)
                begin
                    repeat (BAUD_DIV)
                        @(posedge vif.clk);
                end

            end

            // Receive parity bit
            if(PARITY_ENABLE)
            begin

                repeat(BAUD_DIV)
                    @(posedge vif.clk);

                tr.parity = vif.tx;

            end

            // Receive STOP bit
            repeat(BAUD_DIV)
                @(posedge vif.clk);

            if(vif.tx != 1'b1)
            begin
                $display("[MONITOR] ERROR : Invalid STOP Bit");
            end

            $display("--------------------------------");
            $display("[MONITOR] Transaction Received");
            tr.display();
            $display("--------------------------------");

            // Send reconstructed transaction
            mbx.put(tr);

        end

    endtask

endclass