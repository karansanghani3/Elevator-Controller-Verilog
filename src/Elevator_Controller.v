`timescale 1ns/1ps

module elevator_controller(
    input            clk,
    input            reset,
    input      [2:0] request_floor,
    input            req_valid,
    output reg [2:0] current_floor,
    output reg       motor_up,
    output reg       motor_down,
    output reg       door_open
);

    parameter IDLE      = 2'b00;
    parameter MOVE_UP   = 2'b01;
    parameter MOVE_DOWN = 2'b10;
    parameter OPEN_DOOR = 2'b11;

    reg [1:0] state;
    reg [7:0] req;
    reg [2:0] target_floor;

    always @(posedge clk or posedge reset)
    begin
        if (reset)
        begin
            state         <= IDLE;
            current_floor <= 3'd0;
            motor_up      <= 1'b0;
            motor_down    <= 1'b0;
            door_open     <= 1'b0;
            req           <= 8'b0;
            target_floor  <= 3'd0;
        end
        else
        begin
            if (req_valid)
                req[request_floor] <= 1'b1;

            case (state)
                IDLE:
                begin
                    motor_up   <= 1'b0;
                    motor_down <= 1'b0;
                    door_open  <= 1'b0;

                    if (req != 8'b0)
                    begin
                        if (req[current_floor])
                        begin
                            state <= OPEN_DOOR;
                        end
                        else if ((current_floor < 7) && req[current_floor + 1])
                        begin
                            target_floor <= current_floor + 1;
                            state        <= MOVE_UP;
                        end
                        else if ((current_floor > 0) && req[current_floor - 1])
                        begin
                            target_floor <= current_floor - 1;
                            state        <= MOVE_DOWN;
                        end
                        else if ((current_floor < 6) && req[current_floor + 2])
                        begin
                            target_floor <= current_floor + 2;
                            state        <= MOVE_UP;
                        end
                        else if ((current_floor > 1) && req[current_floor - 2])
                        begin
                            target_floor <= current_floor - 2;
                            state        <= MOVE_DOWN;
                        end
                        else if ((current_floor < 5) && req[current_floor + 3])
                        begin
                            target_floor <= current_floor + 3;
                            state        <= MOVE_UP;
                        end
                        else if ((current_floor > 2) && req[current_floor - 3])
                        begin
                            target_floor <= current_floor - 3;
                            state        <= MOVE_DOWN;
                        end
                        else if ((current_floor < 4) && req[current_floor + 4])
                        begin
                            target_floor <= current_floor + 4;
                            state        <= MOVE_UP;
                        end
                        else if ((current_floor > 3) && req[current_floor - 4])
                        begin
                            target_floor <= current_floor - 4;
                            state        <= MOVE_DOWN;
                        end
                        else if ((current_floor < 3) && req[current_floor + 5])
                        begin
                            target_floor <= current_floor + 5;
                            state        <= MOVE_UP;
                        end
                        else if ((current_floor > 4) && req[current_floor - 5])
                        begin
                            target_floor <= current_floor - 5;
                            state        <= MOVE_DOWN;
                        end
                        else if ((current_floor < 2) && req[current_floor + 6])
                        begin
                            target_floor <= current_floor + 6;
                            state        <= MOVE_UP;
                        end
                        else if ((current_floor > 5) && req[current_floor - 6])
                        begin
                            target_floor <= current_floor - 6;
                            state        <= MOVE_DOWN;
                        end
                        else if ((current_floor < 1) && req[current_floor + 7])
                        begin
                            target_floor <= current_floor + 7;
                            state        <= MOVE_UP;
                        end
                        else if ((current_floor > 6) && req[current_floor - 7])
                        begin
                            target_floor <= current_floor - 7;
                            state        <= MOVE_DOWN;
                        end
                    end
                end

                MOVE_UP:
                begin
                    motor_up   <= 1'b1;
                    motor_down <= 1'b0;
                    door_open  <= 1'b0;

                    if (current_floor < 3'd7)
                    begin
                        current_floor <= current_floor + 3'd1;
                        if (req[current_floor + 3'd1] || (current_floor + 3'd1 == target_floor))
                            state <= OPEN_DOOR;
                    end
                    else
                    begin
                        state <= OPEN_DOOR;
                    end
                end

                MOVE_DOWN:
                begin
                    motor_up   <= 1'b0;
                    motor_down <= 1'b1;
                    door_open  <= 1'b0;

                    if (current_floor > 3'd0)
                    begin
                        current_floor <= current_floor - 3'd1;
                        if (req[current_floor - 3'd1] || (current_floor - 3'd1 == target_floor))
                            state <= OPEN_DOOR;
                    end
                    else
                    begin
                        state <= OPEN_DOOR;
                    end
                end

                OPEN_DOOR:
                begin
                    motor_up   <= 1'b0;
                    motor_down <= 1'b0;
                    door_open  <= 1'b1;

                    req[current_floor] <= 1'b0;
                    state              <= IDLE;
                end

                default: state <= IDLE;
            endcase
        end
    end

endmodule
