# Bench for the regex dissect change: base vs branch.
# Run: tclsh regex-dissect-bench.tcl
# Output: one line per case: "<name> <microseconds per iteration>".

proc bench {name iters script} {
    uplevel #0 $script
    set us [lindex [time [list uplevel #0 $script] $iters] 0]
    puts [format "%-24s %12.2f" $name $us]
}

# Log lines with several capture groups.
set line {2026-12-04 10:31:07.123 [worker-12] WARN  net.http: request /api/v1/items?id=42 took 1834 ms status=503}
set logre {^(\d{4})-(\d\d)-(\d\d) (\d\d):(\d\d):(\d\d)\.(\d+) \[([^\]]+)\] (\w+)\s+([\w.]+): (.*) took (\d+) ms status=(\d+)$}
bench log-parse-captures 20000 {
    regexp $logre $line -> y mo d h mi s ms th lvl mod msg dur st
}

# regexp -all -inline over CSV-like text.
set csv {}
for {set i 0} {$i < 200} {incr i} {
    append csv "$i,name$i,\"quoted, field $i\",[expr {$i * 3.5}],ok\n"
}
bench csv-all-inline 200 {
    regexp -all -inline {("[^"]*"|[^,\n]*)(,|\n)} $csv
}

# No captures: must not get slower.
set text [string repeat {the quick brown fox jumps over the lazy dog } 200]
bench nocapture-match 2000 {
    regexp {lazy\s+dog\s+$} $text
}
bench nocapture-all 200 {
    regexp -all {o[a-z]+} $text
}

# Back reference in an iteration: the case that the change targets.
bench backref-even-40 200 {
    regexp {^(?:(x+)\1)*$} [string repeat x 40]
}
foreach n {21 27 33 39} {
    bench backref-odd-$n 1 [list regexp {^(?:(x+)\1)*$} [string repeat x $n]]
}
foreach n {21 27 33 39} {
    bench backref-odd-lazy-$n 1 [list regexp {^(?:(x+?)\1)*$} [string repeat x $n]]
}
