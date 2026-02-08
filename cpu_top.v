module cpu_top (
  input wire clk,
  input wire rst
);

  // phase
  wire [2:0] phase;

  // instruction fields
  wire [3:0] opcode;
  wire [7:0] ir_addr;

  // datapath
  wire [7:0] pc_addr;
  wire [7:0] addr;
  wire [7:0] data;
  wire [7:0] alu_out;
  wire [7:0] ac_out;

  // flags
  wire zero;

  // control signals
  wire ld_ir;
  wire ld_ac;
  wire ld_pc;
  wire inc_pc;
  wire rd;
  wire wr;
  wire data_e;
  wire sel;
  wire halt;

  // Phase Generator
  counter_clk u_phase (
    .clk   (clk),
    .rst   (rst),
    .phase (phase)
  );

  // Controller
  controller u_ctrl (
    .phase  (phase),
    .opcode (opcode),
    .zero   (zero),
    .ld_ir  (ld_ir),
    .ld_ac  (ld_ac),
    .ld_pc  (ld_pc),
    .inc_pc (inc_pc),
    .rd     (rd),
    .wr     (wr),
    .data_e (data_e),
    .sel    (sel),
    .halt   (halt)
  );

  // Program Counter
  counter_pc u_pc (
    .clk     (clk),
    .rst     (rst),
    .ld_pc   (ld_pc),
    .inc_pc  (inc_pc),
    .pc_addr (pc_addr)
  );

  // Address MUX
  address_mux u_addr_mux (
    .sel  (sel),
    .pc   (pc_addr),
    .ir   (ir_addr),
    .addr (addr)
  );

  // Memory
  memory u_mem (
    .clk  (clk),
    .rd   (rd),
    .wr   (wr),
    .addr (addr),
    .data (data)
  );

  // Instruction Register
  register_ir u_ir (
    .clk     (clk),
    .rst     (rst),
    .ld_ir   (ld_ir),
    .data    (data),
    .opcode  (opcode),
    .ir_addr (ir_addr)
  );

  // ALU
  alu u_alu (
    .a      (ac_out),
    .b      (data),
    .opcode (opcode),
    .result (alu_out),
    .zero   (zero)
  );

  // Accumulator
  register_ac u_ac (
    .clk   (clk),
    .rst   (rst),
    .ld_ac (ld_ac),
    .d     (alu_out),
    .q     (ac_out)
  );

endmodule

