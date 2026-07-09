class uart_transaction;

    rand bit [7:0] data;

    rand bit parity_enable;

    rand bit parity_type;
    
    bit parity;

    constraint ascii_c
    {
        data inside {[8'd65:8'd90]};
    }

    constraint parity_c
    {
        if(parity_enable==0)
            parity_type==0;
    }

    function new();

    endfunction

    function void display();

        $display("--------------------------------");

        $display("Character       : %c", data);

        $display("ASCII           : %0d", data);

        $display("Parity Enable   : %0d", parity_enable);

        $display("Parity Type     : %0d", parity_type);

        $display("--------------------------------");

    endfunction

endclass