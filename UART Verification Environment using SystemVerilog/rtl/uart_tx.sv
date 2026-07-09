module uart_tx
(
    input  logic       clk,
    input  logic       rst,

    input  logic       tx_start,
    input  logic [7:0] data_in,

    output logic       tx,
    output logic       tx_busy
);

    //----------------------------------------------------------
    // Parameters
    //----------------------------------------------------------
    parameter BAUD_DIV      = 13'd5207;
    parameter PARITY_ENABLE = 1'b1;
    parameter ODD_PARITY    = 1'b0;

    //----------------------------------------------------------
    // State Declaration
    //----------------------------------------------------------
    typedef enum logic [2:0]
    {
        IDLE,
        START,
        DATA,
        PARITY,
        STOP
    } state_t;

    //----------------------------------------------------------
    // Registers
    //----------------------------------------------------------
    state_t state;

    logic [7:0]  shift_reg;
    logic [2:0]  bit_count;
    logic [12:0] baud_count;

    logic parity_bit;

    //----------------------------------------------------------
    // UART Transmitter FSM
    //----------------------------------------------------------
    always_ff @(posedge clk or posedge rst)
    begin

        if (rst)
        begin
            state      <= IDLE;
            tx         <= 1'b1;
            tx_busy    <= 1'b0;

            shift_reg  <= 8'd0;
            bit_count  <= 3'd0;
            baud_count <= 13'd0;
            parity_bit <= 1'b0;
        end
        else
        begin

            case(state)

            //--------------------------------------------------
            // IDLE
            //--------------------------------------------------
            IDLE:
            begin
                tx      <= 1'b1;
                tx_busy <= 1'b0;

                if(tx_start)
                begin
                    shift_reg  <= data_in;
                    bit_count  <= 3'd0;
                    baud_count <= 13'd0;

                    // -------- Parity Calculation --------
                    if(PARITY_ENABLE)
                    begin
                        if(ODD_PARITY)
                            parity_bit <= ~(^data_in);
                        else
                            parity_bit <= ^data_in;
                    end

                    tx_busy <= 1'b1;
                    state   <= START;
                end
            end

            //--------------------------------------------------
            // START
            //--------------------------------------------------
            START:
            begin
                tx      <= 1'b0;
                tx_busy <= 1'b1;

                if(baud_count == BAUD_DIV)
                begin
                    baud_count <= 13'd0;
                    state      <= DATA;
                end
                else
                begin
                    baud_count <= baud_count + 1'b1;
                end
            end

            //--------------------------------------------------
            // DATA
            //--------------------------------------------------
            DATA:
            begin
                tx_busy <= 1'b1;

                if(baud_count == BAUD_DIV)
                begin
                    baud_count <= 13'd0;

                    tx <= shift_reg[0];

                    shift_reg <= shift_reg >> 1;

                    if(bit_count == 3'd7)
                    begin
                        if(PARITY_ENABLE)
                            state <= PARITY;
                        else
                            state <= STOP;
                    end
                    else
                    begin
                        bit_count <= bit_count + 1'b1;
                    end
                end
                else
                begin
                    baud_count <= baud_count + 1'b1;
                end
            end

            //--------------------------------------------------
            // PARITY
            //--------------------------------------------------
            PARITY:
            begin
                tx      <= parity_bit;
                tx_busy <= 1'b1;

                if(baud_count == BAUD_DIV)
                begin
                    baud_count <= 13'd0;
                    state      <= STOP;
                end
                else
                begin
                    baud_count <= baud_count + 1'b1;
                end
            end

            //--------------------------------------------------
            // STOP
            //--------------------------------------------------
            STOP:
            begin
                tx      <= 1'b1;
                tx_busy <= 1'b1;

                if(baud_count == BAUD_DIV)
                begin
                    baud_count <= 13'd0;
                    tx_busy    <= 1'b0;
                    state      <= IDLE;
                end
                else
                begin
                    baud_count <= baud_count + 1'b1;
                end
            end

            default:
            begin
                state <= IDLE;
            end

            endcase

        end

    end

endmodule