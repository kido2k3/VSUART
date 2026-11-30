//===========================================================================
//-- Author         : manhndd
//-- Name           : vsuart_sta_rd_stall_seq (virtual sequence)
//-- Description    : STA read after an RX error while PADDR stayed on STA must not stall APB
//-- History        : ver.1.00 (26/11/29) 1st release
//===========================================================================
class vsuart_sta_rd_stall_seq extends vsuart_base_seq;
    `uvm_object_utils(vsuart_sta_rd_stall_seq)

    function new(string name = "vsuart_sta_rd_stall_seq");
        super.new(name);
    endfunction

    task stall_case(string tag, bit par_err, bit frm_err);
        uvm_reg_data_t sta;
        uvm_event      ev_err = uvm_event_pool::get_global(EV_ERR_IRQ);

        `uvm_info(get_type_name, $sformatf("[%s] parity_error=%0b frame_error=%0b",
                  tag, par_err, frm_err), UVM_LOW)

        // park PADDR on STA, no error pending yet
        read_reg(ral.STA, sta);
        expect_field(sta, ral.STA.PRERR, 0);
        expect_field(sta, ral.STA.FRERR, 0);

        // no APB access from here until the STA read below
        uart_wdata(par_err, frm_err);
        ev_err.wait_on();

        `uvm_info(get_type_name, $sformatf("[%s] reading STA, a hang here means PREADY stuck low", tag), UVM_LOW)
        read_reg(ral.STA, sta);
        expect_field(sta, ral.STA.PRERR, par_err);
        expect_field(sta, ral.STA.FRERR, frm_err);
        read_reg(ral.STA, sta);
        expect_field(sta, ral.STA.PRERR, 0);
        expect_field(sta, ral.STA.FRERR, 0);

        clear_irq(ral.IFS.ERRIFS);
        check_field(ral.IFS.ERRIFS, 0);
    endtask

    virtual task body();

        init_rst(13, 10000);
        config_default();
        stall_case("parity",  1'b1, 1'b0);
        stall_case("framing", 1'b0, 1'b1);

    endtask
endclass
