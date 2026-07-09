class uart_generator;

   mailbox drv_mbx;
mailbox exp_mbx;
    uart_transaction tr;

    function new(
        mailbox drv_mbx
mailbox exp_mbx);

 this .drv_mbx = drv_mbx;
this.exp_mbx = exp_mbx;
endfunction

    task run();
     
repeat (10)
        begin
            tr = new();
 assert(tr.randomize());
           drv_mbx.put(tr);
           exp_mbx.put(tr);
$display("[GENERATOR] Generated Transaction");
tr.display();
 end
endtask

endclass