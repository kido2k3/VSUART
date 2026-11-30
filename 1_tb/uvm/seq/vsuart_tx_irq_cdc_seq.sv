//===========================================================================
//-- Author         : manhndd
//-- Name           : vsuart_tx_irq_cdc_seq (virtual sequence)
//-- Description    : One TX interrupt per character (TXISEL = 00) across the sys_clk / pclk ratio
//-- History        : ver.1.00 (26/12/01) 1st release
//===========================================================================
class vsuart_tx_irq_cdc_seq extends vsuart_base_seq;
    `uvm_object_utils(vsuart_tx_irq_cdc_seq)

    // characters checked one by one
    int unsigned n_irq_chars = 16;

    function new(string name = "vsuart_tx_irq_cdc_seq");
        super.new(name);
    endfunction

    // TXISEL = 00: TXIFS is set when a character moves from the TX FIFO to the shift register
    task tx_irq_per_char(int unsigned idx);
        uvm_reg_data_t ifs;

        apb_wr_data();
        wait_field(ral.STA.TRSTA, 0);   // character taken by the shift register
        wait_field(ral.STA.TRSTA, 1);   // frame sent

        read_reg(ral.IFS, ifs);
        if (!ifs[ral.IFS.TXIFS.get_lsb_pos()])
            `uvm_error("CDC_TX_IRQ", $sformatf("char %0d: TXIFS not set (IFS=0x%0h), interrupt lost across sys_clk -> pclk",
                       idx, ifs))
        check_irq(EV_TX_IRQ, 1);

        clear_irq(ral.IFS.TXIFS);
        check_field(ral.IFS.TXIFS, 0);  // readback also lets irq_mon sample the falling edge
        check_irq(EV_TX_IRQ, 0);
    endtask

    virtual task body();
        if (cfg == null || ral == null)
            `uvm_fatal("CDC_IRQ_SETUP", "cfg/ral not connected")
        `uvm_info(get_type_name, "Body entered...", UVM_LOW)

        init_rst(13, 10000);
        config_default();
        check_field(ral.CR.TXISEL, 2'b00);   // set by config_default()
        check_field(ral.IE.TXTE, 1);
        check_irq(EV_TX_IRQ, 0);

        for (int i = 0; i < n_irq_chars; i++)
            tx_irq_per_char(i);

        `uvm_info(get_type_name, "Body end...", UVM_LOW)
    endtask
endclass
