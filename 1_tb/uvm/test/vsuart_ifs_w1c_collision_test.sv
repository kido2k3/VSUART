//===========================================================================
//-- Author         : manhndd
//-- Name           : vsuart_ifs_w1c_collision_test
//-- Description    : Runs vsuart_ifs_w1c_collision_seq (IFS write vs ERRIFS set)
//-- History        : ver.1.00 (26/11/29) 1st release
//===========================================================================
class vsuart_ifs_w1c_collision_test extends base_test;
    `uvm_component_utils(vsuart_ifs_w1c_collision_test)

    function new(string name = "vsuart_ifs_w1c_collision_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        set_type_override_by_type(vsuart_base_seq::get_type(), vsuart_ifs_w1c_collision_seq::get_type());
        super.build_phase(phase);
        cfg.check_parity_error = 0;
        cfg.check_frame_error = 0;
        cfg.set_sys_freq(112);
    endfunction
endclass
