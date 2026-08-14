`timescale 1ns/1ps

module tb_elevator_controller;

reg clk;
reg reset;
reg [2:0] request_floor;

wire [2:0] current_floor;
wire motor_up;
wire motor_down;
wire door_open;

elevator_controller DUT(
    clk,
    reset,
    request_floor,
    current_floor,
    motor_up,
    motor_down,
    door_open
);


always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    request_floor = 0;

    #20;
    reset = 0;

    #20;
    request_floor = 3;

    #60;

 
    request_floor = 1;

    #50;

  
    request_floor = 0;

    #40;

   
    request_floor = 4;

    #100;

    $finish;
end

initial
begin
    $monitor(
        "Time=%0t Req=%0d Current=%0d UP=%b DOWN=%b DOOR=%b",
        $time,
        request_floor,
        current_floor,
        motor_up,
        motor_down,
        door_open
    );
end

endmodule
