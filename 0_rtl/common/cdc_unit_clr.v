//===========================================================================
//-- File Version    : 1.00
//-- Date            : 26/12/5
//-- Author          : kido
//-- IP Name         : CDC unit handshake (synchronizer + clear)
//-- History         : ver.1.00 (26/12/5) 1st release
//--                 :
//===========================================================================
// input is one-shot pulse, output is also one-shot pulse
// no condition bettween w_clk and r_clk
module cdc_unit_clr (
    // WRITE SIDE
    input                   w_clk,
    input                   w_rst_n,
    input                   i_w_data,
    // READ SIDE
    input                   r_clk,
    input                   r_rst_n,
    output                  o_r_data
);
//---------------------------------------------------------------------------
    // PARAMETER HERE
//---------------------------------------------------------------------------
    // VARIABLE
    wire w_data;
    reg w_data_r;
    wire w_ready;
    wire pos_w_ready;
//---------------------------------------------------------------------------
    always @(posedge w_clk or negedge w_rst_n)begin
        if(!w_rst_n)begin
            w_data_r <= 1'b0;
        end else if (pos_w_ready) begin
            w_data_r <= 1'b0;
        end else if(i_w_data)begin
            w_data_r <= 1'b1;
        end
    end
    assign w_data = w_data_r | i_w_data;
    // send data to r_clk domain, then handshake by self ready
    cdc_unit_hs u_cdc_unit_hs (
        .w_clk(w_clk),
        .w_rst_n(w_rst_n),
        .i_w_data(w_data),
        .o_w_ready(w_ready),
        .r_clk(r_clk),
        .r_rst_n(r_rst_n),
        .o_r_data(o_r_data)
    );
	edge_det #(.MODE(1)) u_pos_w_ready(.clk(w_clk), .rst_n(w_rst_n), .i_data(w_ready), .o_data(pos_w_ready));

//---------------------------------------------------------------------------
endmodule
