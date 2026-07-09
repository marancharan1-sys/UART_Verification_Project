class uart_env;

    //==========================================================
    // Virtual Interface
    //==========================================================
    virtual uart_if vif;

    //==========================================================
    // Mailboxes
    //==========================================================
    mailbox gen_drv_mbx;
    mailbox exp_mbx;
    mailbox mon_mbx;

    //==========================================================
    // Verification Components
    //==========================================================
    uart_generator  gen;
    uart_driver     drv;
    uart_monitor    mon;
    uart_scoreboard scr;

    //==========================================================
    // Constructor
    //==========================================================
    function new(
        virtual uart_if vif
    );

        // Store Virtual Interface
        this.vif = vif;

        // Create Mailboxes
        gen_drv_mbx = new();
        exp_mbx     = new();
        mon_mbx     = new();

        // Create Components
        gen = new(gen_drv_mbx, exp_mbx);
        drv = new(gen_drv_mbx, vif);
        mon = new(mon_mbx, vif);
        scr = new(exp_mbx, mon_mbx);

    endfunction

    //==========================================================
    // Run Environment
    //==========================================================
    task run();

        fork
            gen.run();
            drv.run();
            mon.run();
            scr.run();
        join

    endtask

endclass








/*class uart_env;
virtual uart_if vif;
mailbox exp_mbx;
mailbox mon_mbx;
mailbox gen_drv_mbx;
uart_generator gen;
uart_driver drv;
uart_monitor mon;
uart_scoreboard scr;

    function new(

    virtual uart_if vif
    );
    this.vif = vif;
    gen_drv_mbx = new();
exp_mbx     = new();
mon_mbx     = new();
    gen = new(gen_drv_mbx, exp_mbx);
    drv = new(gen_drv_mbx, vif);
    mon = new(mon_mbx, vif);
    scr = new(exp_mbx, mon_mbx);

 
endfunction
task run();
fork
    
    gen.run();
    drv.run();
    mon.run();
    scr.run();
join
endtask
endclass