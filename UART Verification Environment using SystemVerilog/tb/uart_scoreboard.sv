class uart_scoreboard;

    mailbox exp_mbx;
    mailbox mon_mbx;

    uart_transaction exp_tr;
    uart_transaction mon_tr;

    function new(
    mailbox exp_mbx,
    mailbox mon_mbx
);

    this.exp_mbx = exp_mbx;
    this.mon_mbx = mon_mbx;

endfunction
task run();

    forever
    begin

        exp_mbx.get(exp_tr);

        mon_mbx.get(mon_tr);

        // Compare
        if(exp_tr.data == mon_tr.data)
begin

    $display("[SCOREBOARD] PASS");

end
else
begin

    $display("[SCOREBOARD] FAIL");

    $display("Expected : %0h", exp_tr.data);

    $display("Received : %0h", mon_tr.data);

end 
        


    end

endtask
endclass