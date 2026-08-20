module file_crypto (
    input clk,
    input reset,

    // 0 = Encryption
    // 1 = Decryption
    input mode,

    // 8-bit data byte
    input [7:0] data_in,

    // 8-bit encryption key
    input [7:0] key,

    // Processed data
    output reg [7:0] data_out,

    // Indicates processing is complete
    output reg done
);

    always @(posedge clk or posedge reset) begin

        if (reset) begin

            data_out <= 8'd0;
            done <= 1'b0;

        end

        else begin

            // XOR encryption/decryption
            data_out <= data_in ^ key;

            done <= 1'b1;

        end

    end

endmodule
