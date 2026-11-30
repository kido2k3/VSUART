//===========================================================================
//-- Author         : manhndd
//-- Name           : vsuart_ifs_w1c_collision_seq (virtual sequence)
//-- Description    : ERRIFS set by an RX error must not be lost while software writes IFS
//-- History        : ver.1.00 (26/11/29) 1st release
//===========================================================================
class vsuart_ifs_w1c_collision_seq extends vsuart_base_seq;
    `uvm_object_utils(vsuart_ifs_w1c_collision_seq)

    // parity error frames; each one has ~1/3 chance to hit an IFS write cycle
    int unsigned n_frames = 32;
    // higher baud -> fewer IFS writes per frame
    int unsigned stress_baud = 115200;

    function new(string name = "vsuart_ifs_w1c_collision_seq");
        super.new(name);
    endfunction

    virtual task body();
        bit frame_done;
        if (cfg == null || ral == null)
            `uvm_fatal("W1C_SETUP", "cfg/ral not connected")
        `uvm_info(get_type_name, "Body entered...", UVM_LOW)

        init_rst(13, 10000);
        config_default();
        set_dut_baud(1'b1, stress_baud);
        cfg.u_cfg.baudrate = stress_baud;
        cfg.u_cfg.clks_per_bit_cal();
        uvm_config_db #(vsuart_cfg) :: set (null, "*", "cfg", cfg);

        for (int i = 0; i < n_frames; i++) begin
            // TXIFS stays 0 (TX is not used): writing 1 to it only puts an IFS
            // write on the bus, it clears nothing and adds no ready stall
            frame_done = 0;
            fork
                begin
                    uart_wdata(1'b1, 1'b0);
                    frame_done = 1;
                end
                while (!frame_done) clear_irq(ral.IFS.TXIFS);
            join

            // the parity error is set before the frame ends
            check_field(ral.IFS.ERRIFS, 1);
            check_field(ral.IFS.TXIFS, 0);
            clear_irq(ral.IFS.ERRIFS);
            check_field(ral.IFS.ERRIFS, 0);
        end

        `uvm_info(get_type_name, "Body end...", UVM_LOW)
    endtask
endclass
