module catapult_top(
    input  logic clk,
    input  logic n_rst,       // active-low reset
    input  logic btn,         // button to trigger process
    input  logic echo,        // ultrasonic echo
    output logic trig,        // ultrasonic trigger
    output logic seek_servo,  // Sends PWM to sweeping servo
    output logic fire_servo   // Sends PWM to firing servo
);


// State machine controlling signals
logic rst;
logic valid;
logic in_range;
logic target_found;
logic seek_enable;
logic engage_enable;


// For simplicity, I want convert active-low reset to active high-reset
assign rst = ~n_rst;


// To prevent accidental triggering
assign target_found = valid && in_range;


ultrasonic_interpreter #(
    .CLK_HZ(100_000_000),
    .MIN_DIST_CM(50)
)  u_ultrasonic (
        .clk(clk),
        .rst(rst),
        .echo(echo),
        .trig(trig),
        .valid(valid),
        .in_range(in_range)
);

state_controller state(
        .clk(clk),
        .n_rst(n_rst),
        .btn(btn),
        .target_found(target_found),
        .seek_enable(seek_enable),
        .engage_enable(engage_enable)
);

servo_sweep_top seeking_servo(
    .clk(clk),
    .rst(rst),
    .active(seek_enable),
    .servo_out(seek_servo)
);

firing_servo firing_servo(
    .clk(clk),
    .rst(rst),
    .fire(engage_enable),
    .servo_out(fire_servo)
);

endmodule
