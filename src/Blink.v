
`timescale 1 ns / 1 ps

module Blink #(
    // Users to add parameters here

    // User parameters ends
    // Do not modify the parameters beyond this line


    // Parameters of Axi Slave Bus Interface S00_AXI
    parameter integer C_S00_AXI_DATA_WIDTH = 32,
    parameter integer C_S00_AXI_ADDR_WIDTH = 4
) (
    // Users to add ports here

    // User ports ends
    // Do not modify the ports beyond this line


    // Ports of Axi Slave Bus Interface S00_AXI
    input wire s00_axi_aclk,
    input wire s00_axi_aresetn,
    input wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_awaddr,
    input wire [2 : 0] s00_axi_awprot,
    input wire s00_axi_awvalid,
    output wire s00_axi_awready,
    input wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_wdata,
    input wire [(C_S00_AXI_DATA_WIDTH/8)-1 : 0] s00_axi_wstrb,
    input wire s00_axi_wvalid,
    output wire s00_axi_wready,
    output wire [1 : 0] s00_axi_bresp,
    output wire s00_axi_bvalid,
    input wire s00_axi_bready,
    input wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_araddr,
    input wire [2 : 0] s00_axi_arprot,
    input wire s00_axi_arvalid,
    output wire s00_axi_arready,
    output wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_rdata,
    output wire [1 : 0] s00_axi_rresp,
    output wire s00_axi_rvalid,
    input wire s00_axi_rready
);
  // Instantiation of Axi Bus Interface S00_AXI
  Blink_slave_lite_v1_0_S00_AXI #(
      .C_S_AXI_DATA_WIDTH(C_S00_AXI_DATA_WIDTH),
      .C_S_AXI_ADDR_WIDTH(C_S00_AXI_ADDR_WIDTH)
  ) Blink_slave_lite_v1_0_S00_AXI_inst (
      .S_AXI_ACLK(s00_axi_aclk),
      .S_AXI_ARESETN(s00_axi_aresetn),
      .S_AXI_AWADDR(s00_axi_awaddr),
      .S_AXI_AWPROT(s00_axi_awprot),
      .S_AXI_AWVALID(s00_axi_awvalid),
      .S_AXI_AWREADY(s00_axi_awready),
      .S_AXI_WDATA(s00_axi_wdata),
      .S_AXI_WSTRB(s00_axi_wstrb),
      .S_AXI_WVALID(s00_axi_wvalid),
      .S_AXI_WREADY(s00_axi_wready),
      .S_AXI_BRESP(s00_axi_bresp),
      .S_AXI_BVALID(s00_axi_bvalid),
      .S_AXI_BREADY(s00_axi_bready),
      .S_AXI_ARADDR(s00_axi_araddr),
      .S_AXI_ARPROT(s00_axi_arprot),
      .S_AXI_ARVALID(s00_axi_arvalid),
      .S_AXI_ARREADY(s00_axi_arready),
      .S_AXI_RDATA(s00_axi_rdata),
      .S_AXI_RRESP(s00_axi_rresp),
      .S_AXI_RVALID(s00_axi_rvalid),
      .S_AXI_RREADY(s00_axi_rready)
  );

  // Add user logic here

  // User logic ends

`ifdef FORMAL

  localparam F_LGDEPTH = 4;

  wire [(F_LGDEPTH-1):0] f_axi_awr_outstanding, f_axi_wr_outstanding, f_axi_rd_outstanding;

  faxil_slave #(
      .C_AXI_DATA_WIDTH(C_S00_AXI_DATA_WIDTH),
      .C_AXI_ADDR_WIDTH(C_S00_AXI_ADDR_WIDTH),
      .F_LGDEPTH(F_LGDEPTH)
  ) properties (
      .i_clk(s00_axi_aclk),
      .i_axi_reset_n(s00_axi_aresetn),
      //
      .i_axi_awaddr(s00_axi_awaddr),
      .i_axi_awprot(s00_axi_awprot),
      .i_axi_awvalid(s00_axi_awvalid),
      .i_axi_awready(s00_axi_awready),
      //
      .i_axi_wdata(s00_axi_wdata),
      .i_axi_wstrb(s00_axi_wstrb),
      .i_axi_wvalid(s00_axi_wvalid),
      .i_axi_wready(s00_axi_wready),
      //
      .i_axi_bresp(s00_axi_bresp),
      .i_axi_bvalid(s00_axi_bvalid),
      .i_axi_bready(s00_axi_bready),
      //
      .i_axi_araddr(s00_axi_araddr),
      .i_axi_arprot(s00_axi_arprot),
      .i_axi_arvalid(s00_axi_arvalid),
      .i_axi_arready(s00_axi_arready),
      //
      .i_axi_rdata(s00_axi_rdata),
      .i_axi_rresp(s00_axi_rresp),
      .i_axi_rvalid(s00_axi_rvalid),
      .i_axi_rready(s00_axi_rready),
      //
      .f_axi_rd_outstanding(f_axi_rd_outstanding),
      .f_axi_wr_outstanding(f_axi_wr_outstanding),
      .f_axi_awr_outstanding(f_axi_awr_outstanding)
  );

  always @(*)
    if (s00_axi_aresetn) begin
      assert (f_axi_rd_outstanding == ((s00_axi_rvalid) ? 1 : 0));
      assert (f_axi_wr_outstanding == ((s00_axi_bvalid) ? 1 : 0));
    end

  always @(*) assert (f_axi_awr_outstanding == f_axi_wr_outstanding);

`endif

endmodule

