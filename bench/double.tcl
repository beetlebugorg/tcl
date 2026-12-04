# Extra cases for the inline double paths of TEBC.
# Output: one line per case, "NAME MICROSECONDS".

proc mixedLoop {n} {
    set s 0.0
    for {set i 0} {$i < $n} {incr i} {
	set s [expr {$s + $i * 0.5 - $i / 4.0}]
    }
    return $s
}

proc compareLoop {n} {
    set c 0
    set x 0.0
    for {set i 0} {$i < $n} {incr i} {
	set x [expr {$x + 0.25}]
	if {$x > 100.0} {
	    set x [expr {$x - 100.0}]
	    incr c
	}
    }
    return $c
}

foreach {name cmd} {
    double-mixed {mixedLoop 200000}
    double-compare {compareLoop 200000}
} {
    eval $cmd
    set us [lindex [time $cmd 5] 0]
    puts "$name [expr {round($us)}]"
}
