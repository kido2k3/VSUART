#!/bin/bash
# ===========================================================
# Author : kido
# Name   : synth.sh
# Purpose: Run synthesis, STA, and summarize area & timing
# ===========================================================

set -e

TECHS=(hs)
CORNERS=(TT SS FF)

run_synth() {
    yosys -c yosys_syn.tcl
}

run_sta() {
    for tech in "${TECHS[@]}"; do
        for corner in "${CORNERS[@]}"; do
            TECH="$tech" CORNER="$corner" sta -no_splash -exit vsuart_sta.sdc > "sta_${tech}_${corner}.log"
        done
    done
}

print_summary() {
    printf "%-35s | %15s | %15s\n" \
        "Name" "Area (um2)" "Violated count"

    printf '%s\n' "--------------------------------------------------------------------------"

    for tech in "${TECHS[@]}"; do
        for corner in "${CORNERS[@]}"; do
            local name="vsuart_gate_${tech}_${corner}.v"
            local synth_log="synth_${tech}_${corner}.log"
            local sta_log="sta_${tech}_${corner}.log"
            local area="N/A"
            local violated="N/A"

            if [[ -f "$synth_log" ]]; then
                area=$(awk -F': ' '/Chip area for module/ {print $2; exit}' "$synth_log")
                [[ -z "$area" ]] && area="N/A"
            fi

            if [[ -f "$sta_log" ]]; then
                violated=$(grep -cF "slack (VIOLATED)" "$sta_log" || true)
            fi

            printf "%-35s | %15s | %15s\n" \
                "$name" "$area" "$violated"
        done
    done

    printf '%s\n' "--------------------------------------------------------------------------"
}
echo "First synthesis, then STA, then print summary"
run_synth
run_sta
print_summary

echo "Second optimize when timing constraint is not met (Manually choose a corner)"
sed -i 's/nor2_1\b/nor2_4/g' ./*.v
sed -i 's/clkbuf_2\b/clkbuf_8/g' ./*.v
sed -i 's/nand4_1\b/nand4_2/g' ./*.v
sed -i 's/and3_1\b/and3_4/g' ./*.v
sed -i 's/and2_1\b/and2_4/g' ./*.v
sed -i 's/and2_2\b/and2_4/g' ./*.v
run_sta
print_summary