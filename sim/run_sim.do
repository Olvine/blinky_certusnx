# Questa (bundled with Radiant): run the self-checking testbench.
#   cd sim; vsim -c -do run_sim.do
# Expected: FACTORY_PASS checks=18
vlib work
vlog -sv ../rtl/blink.sv blink_tb.sv
vsim -c -onfinish stop blink_tb
run -all
quit -f
