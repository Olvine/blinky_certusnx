# Recreate the Radiant project under build/ from the sources in this repository.
#   radiantc scripts/create_project.tcl
# Then open build/blink_certusnx/blink_certusnx.rdf in the Radiant GUI, or run scripts/build.tcl.

# prj_create changes the working directory, so resolve every path first.
set root [file normalize [file join [file dirname [info script]] ..]]
set dest [file join $root build blink_certusnx]

file delete -force $dest
file mkdir [file join $root build]
prj_create -name blink_certusnx -dir $dest -impl impl_1 \
    -dev LFD2NX-40-8BG256C -performance 8_High-Performance_1.0V -synthesis synplify
prj_add_source [file join $root rtl blink.sv] [file join $root rtl blink_certusnx.sv] \
    [file join $root constraints blink.pdc]
prj_add_source [file join $root sim blink_tb.sv] -simulate_only
prj_set_top_module blink_certusnx
prj_save
puts "Project: [file join $dest blink_certusnx.rdf]"
