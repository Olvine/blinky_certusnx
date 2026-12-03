# Recreate the project and run synthesis, map, place and route, and the bitstream.
#   radiantc scripts/build.tcl
source [file join [file dirname [file normalize [info script]]] create_project.tcl]

prj_run Export -impl impl_1
prj_save

set impl [file join $dest impl_1]
puts "Bitstream: [glob -nocomplain [file join $impl *.bit]]"
set twr [open [file join $impl blink_certusnx_impl_1.twr]]
foreach line [split [read $twr] \n] {
    if {[string match "*Timing Errors:*" $line]} { puts [string trim $line] }
}
close $twr
prj_close
