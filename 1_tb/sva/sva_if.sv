//===========================================================================
//-- Author         : manhndd
//-- Name           : sva_if
//-- Description    : Control interface of the SVA checkers (enables, targets, counters)
//-- History        : ver.1.00 (26/11/14) 1st release
//===========================================================================
interface sva_if;

  // enables bits
  bit rst_chk_en = 1'b1;
  bit tx_chk_en  = 1'b1;
  bit brg_chk_en = 1'b1;

  // baud check (A_TX_BAUD in vsuart_tx_checker)
  int unsigned sys_freq_mhz;          // nominal sys_clk, set by base_test
  int unsigned target_baud  = 0;      // expected baud, 0: no baud check
  real         baud_tol_pct = 2.0;    // allowed |measured - expected| / expected, in %

  // counters (written by the checkers)
  int unsigned n_frames;              // TX frames tracked up to the last stop bit
  int unsigned n_baud_checked;        // frames checked by A_TX_BAUD (target set)


endinterface
