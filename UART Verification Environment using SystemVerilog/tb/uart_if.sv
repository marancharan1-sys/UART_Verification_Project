 interface uart_if;

    //==========================================================
    // Interface Signals
    //==========================================================

    logic        clk;
    logic        rst;

    logic        tx_start;
    logic [7:0]  data_in;

    logic        tx;
    logic        tx_busy;

    //==========================================================
    // Driver Modport
    //==========================================================

    modport DRIVER
    (
        input  clk,
        input  rst,
        input  tx_busy,

        output tx_start,
        output data_in
    );

    //==========================================================
    // Monitor Modport
    //==========================================================

    modport MONITOR
    (
        input clk,
        input rst,

        input tx,
        input tx_busy
    );

    //==========================================================
    // DUT Modport
    //==========================================================

    modport DUT
    (
        input  clk,
        input  rst,
        input  tx_start,
        input  data_in,

        output tx,
        output tx_busy
    );

endinterface 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  /*interface uart_if;

    logic clk;

    logic rst;

    logic tx_start;

    logic [7:0] data_in;

    logic tx;

    logic tx_busy;



    modport DRIVER (

    input  clk,
    input  rst,
    input  tx_busy,

    output tx_start,
    output data_in

);

    modport MONITOR (

    input  clk,
    input  rst,
    input  tx_start,
    input  data_in,

    output tx_busy,
    output tx

);
  modport DUT (

    input  clk,
    input  rst,
    input  tx_start,
    input  data_in,

    output tx_busy,
    output tx,
  );

endinterface