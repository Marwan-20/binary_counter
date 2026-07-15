module main(
  // clk 
  input sys_clk,
  input btn,

  // output
  output [3:0]led
);

wire rest;
reg div_clk;
reg [31:0]count;
localparam [31:0] max_count = 13500000 - 1; // to make the clock change evry 0.5s 

assign rest = ~btn;

always @ (posedge div_clk or posedge rest) begin // the div_clk will be assign down
  if(rest) begin
    led <= 4'b0;
  end
  else begin
    led <= led + 1'b1;
  end
end

// the always block for divideing the clock 
always @ (posedge sys_clk or posedge rest) begin
  if(rest) begin
  count <= 32'b0;
  end 
  else if (count == max_count) begin
    count <= 32'b0;
    div_clk <= ~div_clk; // this line is the dived clock
  end
  else begin
    count <= count + 1'b1;
  end
end


endmodule
