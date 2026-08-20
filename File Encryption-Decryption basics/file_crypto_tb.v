`timescale 1ns/1ps

module file_crypto_tb;

    reg clk;
    reg reset;

    reg mode;

    reg [7:0] data_in;
    reg [7:0] key;

    wire [7:0] data_out;
    wire done;


    // =================================
    // DUT
    // =================================

    file_crypto DUT (

        .clk(clk),
        .reset(reset),

        .mode(mode),

        .data_in(data_in),

        .key(key),

        .data_out(data_out),

        .done(done)

    );


    // =================================
    // CLOCK
    // =================================

    always #5 clk = ~clk;


    initial begin

        // =================================
        // INITIAL VALUES
        // =================================

        clk = 0;

        reset = 1;

        mode = 0;

        data_in = 0;

        key = 0;


        // =================================
        // RESET
        // =================================

        #10;

        reset = 0;


        // =================================
        // ENCRYPTION TEST 1
        // =================================

        mode = 1'b0;

        data_in = 8'b01001000;
        key     = 8'b00101101;

        #10;

        $display("--------------------------------");
        $display("ENCRYPTION");

        $display("Input Data = %b", data_in);
        $display("Key        = %b", key);
        $display("Output     = %b", data_out);
        $display("Done       = %b", done);


        // =================================
        // DECRYPTION TEST 1
        // =================================

        mode = 1'b1;

        data_in = data_out;
        key     = 8'b00101101;

        #10;

        $display("--------------------------------");
        $display("DECRYPTION");

        $display("Encrypted Data = %b", data_in);
        $display("Key            = %b", key);
        $display("Decrypted Data = %b", data_out);
        $display("Done           = %b", done);


        // =================================
        // ENCRYPTION TEST 2
        // =================================

        mode = 1'b0;

        data_in = 8'b01000001;
        key     = 8'b00001111;

        #10;

        $display("--------------------------------");
        $display("ENCRYPTION");

        $display("Input Data = %b", data_in);
        $display("Key        = %b", key);
        $display("Output     = %b", data_out);
        $display("Done       = %b", done);


        // =================================
        // DECRYPTION TEST 2
        // =================================

        mode = 1'b1;

        data_in = data_out;
        key     = 8'b00001111;

        #10;

        $display("--------------------------------");
        $display("DECRYPTION");

        $display("Encrypted Data = %b", data_in);
        $display("Key            = %b", key);
        $display("Decrypted Data = %b", data_out);
        $display("Done           = %b", done);


        // =================================
        // ENCRYPTION TEST 3
        // =================================

        mode = 1'b0;

        data_in = 8'b01001110;
        key     = 8'b10101010;

        #10;

        $display("--------------------------------");
        $display("ENCRYPTION");

        $display("Input Data = %b", data_in);
        $display("Key        = %b", key);
        $display("Output     = %b", data_out);
        $display("Done       = %b", done);


        // =================================
        // DECRYPTION TEST 3
        // =================================

        mode = 1'b1;

        data_in = data_out;
        key     = 8'b10101010;

        #10;

        $display("--------------------------------");
        $display("DECRYPTION");

        $display("Encrypted Data = %b", data_in);
        $display("Key            = %b", key);
        $display("Decrypted Data = %b", data_out);
        $display("Done           = %b", done);


        #10;

        $finish;

    end

endmodule
