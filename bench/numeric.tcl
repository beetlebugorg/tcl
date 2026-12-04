# The bench of integer and double work in procs: a counting loop, integer
# expressions, recursive calls, and the double math of an n-body step.
# One line for each case: NAME MICROSECONDS.
proc intloop {n} {
    set s 0
    for {set i 0} {$i < $n} {incr i} {
        set s [expr {$s + $i * 3 - ($i >> 2)}]
    }
    return $s
}
proc fib {n} {
    if {$n < 2} {return $n}
    expr {[fib [expr {$n - 1}]] + [fib [expr {$n - 2}]]}
}
proc dblloop {n} {
    set x 0.0
    set v 1.0
    for {set i 0} {$i < $n} {incr i} {
        set d [expr {$x - 0.5}]
        set r [expr {sqrt($d * $d + 0.01)}]
        set v [expr {$v - $d / ($r * $r * $r) * 0.001}]
        set x [expr {$x + $v * 0.001}]
    }
    return $x
}
puts "int-loop [lindex [time {intloop 300000} 1] 0]"
puts "fib-25 [lindex [time {fib 22} 1] 0]"
puts "double-loop [lindex [time {dblloop 150000} 1] 0]"
