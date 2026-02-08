module counterfunc
#(
  parameter integer WIDTH=5
 )
 (
  input  wire clk ,
  input  wire rst ,
  input  wire load,
  input  wire enab,
  input  wire [WIDTH-1:0] cnt_in,
  output reg  [WIDTH-1:0] cnt_out 
 );
function automatic [WIDTH-1:0] cnt_func;
  input rst;
  input load;
  input enab;
  input [WIDTH-1:0] cnt_in;
  input [WIDTH-1:0] cnt_cur;
  begin
    if (rst)
      cnt_func = {WIDTH{1'b0}};
    else if (load)
      cnt_func = cnt_in;
    else if (enab)
      cnt_func = cnt_cur + 1'b1;
    else
      cnt_func = cnt_cur;
  end
endfunction


  always @(posedge clk)
     cnt_out <= cnt_func (rst, load, enab ,cnt_in, cnt_out);

endmodule

