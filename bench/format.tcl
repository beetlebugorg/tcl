# Time common format specs. Output: one line for each case, the best
# of 5 runs in ns for each call. Run with the base tclsh and the branch.
proc run {n spec args} {
    set best Inf
    for {set r 0} {$r < 5} {incr r} {
	set t0 [clock microseconds]
	for {set i 0} {$i < $n} {incr i} {
	    format $spec {*}$args
	}
	set t [expr {([clock microseconds] - $t0) * 1000.0 / $n}]
	if {$t < $best} {set best $t}
    }
    return $best
}
set n [expr {[llength $argv] ? [lindex $argv 0] : 200000}]
foreach {label spec vals} {
    d          %d          {12345}
    d-neg      %d          {-7}
    5d         %5d         {42}
    s          %s          {abc}
    .2f        %.2f        {3.14159}
    f          %f          {2.5}
    8.3f       %8.3f       {-1.0004}
    .2f-tie    %.2f        {0.125}
    .2f-big    %.2f        {1e300}
    e          %e          {12345.678}
    g          %g          {0.1}
    mixed      %d:%s:%5.2f {42 abc 3.14159}
} {
    puts [format "%-8s %8.1f ns" $label [run $n $spec {*}$vals]]
}
