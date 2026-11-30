//===========================================================================
//-- Author         : manhndd
//-- Name           : vsuart_sta_rd_stall_test
//-- Description    : Runs vsuart_sta_rd_stall_seq, short timeout turns an APB hang into a fail
//-- History        : ver.1.00 (26/11/29) 1st release
//===========================================================================
class vsuart_sta_rd_stall_test extends base_test;
    `uvm_component_utils(vsuart_sta_rd_stall_test)

    function new(string name = "vsuart_sta_rd_stall_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        set_type_override_by_type(vsuart_base_seq::get_type(), vsuart_sta_rd_stall_seq::get_type());
        super.build_phase(phase);
        // 2 frames at 9600 bps take ~3 ms: a stuck STA read ends at the timeout
        uvm_top.set_timeout(20ms, 1);
        cfg.enable_continous = 1;
        cfg.check_parity_error = 0;
        cfg.check_frame_error = 0;
        cfg.set_sys_freq(112);
    endfunction
endclass
