`timescale 1ns/1ps

module elevator_controller_tb;

    reg clk;
    reg reset;
    reg [2:0] request_floor;
    reg req_valid;

    wire [2:0] current_floor;
    wire motor_up;
    wire motor_down;
    wire door_open;

    elevator_controller uut (
        .clk(clk),
        .reset(reset),
        .request_floor(request_floor),
        .req_valid(req_valid),
        .current_floor(current_floor),
        .motor_up(motor_up),
        .motor_down(motor_down),
        .door_open(door_open)
    );

    always #5 clk = ~clk;

    task press_floor;
        input [2:0] f;
        begin
            @(posedge clk);
            request_floor = f;
            req_valid = 1'b1;
            @(posedge clk);
            req_valid = 1'b0;
        end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        request_floor = 0;
        req_valid = 0;

        #20;
        reset = 0;
        #10;

        press_floor(3'd4);
        #80;

        press_floor(3'd1);
        #80;

        press_floor(3'd7);
        #100;
        press_floor(3'd0);
        #120;

        press_floor(3'd3);
        #50;
        press_floor(3'd6);
        press_floor(3'd2);
        #120;

        press_floor(3'd7);
        #20;
        press_floor(3'd4);
        #120;

        #50;
        $finish;
    end

endmodule
