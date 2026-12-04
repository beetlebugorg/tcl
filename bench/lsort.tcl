# Usage: tclsh lsort-bench.tcl ?n? ?reps?
# Prints one line per case: mode kind n microseconds-per-lsort.
lassign [list {*}$argv 100000 10] n reps
expr {srand(12345)}
for {set i 0} {$i < $n} {incr i} {
    lappend random [expr {int(rand() * $n * 10)}]
}
set sorted [lsort -integer $random]
set reversed [lreverse $sorted]
set nearly $sorted
for {set i 0} {$i < $n / 100} {incr i} {
    lset nearly [expr {int(rand() * $n)}] [expr {int(rand() * $n * 10)}]
}
foreach kind {random sorted reversed nearly} {
    set ints [set $kind]
    set strs {}
    foreach v $ints {
	lappend strs [format k%08d $v]
    }
    foreach {mode list} [list -ascii $strs -integer $ints] {
	set us [lindex [time {lsort $mode $list} $reps] 0]
	puts "lsort[string range $mode 0 end]-$kind $us"
    }
}
