# The bench of binary encode base64 and binary decode base64: 1 MB of
# bytes, 20 times each. One line for each case: NAME MICROSECONDS.
set bytes {}
for {set i 0} {$i < 4096} {incr i} {append bytes [binary format c* [list [expr {$i % 256}] [expr {($i * 7) % 256}] [expr {($i * 13) % 256}]]]}
set data [string repeat $bytes 85]
set enc [binary encode base64 $data]
puts "base64-encode [lindex [time {binary encode base64 $data} 20] 0]"
puts "base64-decode [lindex [time {binary decode base64 $enc} 20] 0]"
puts "base64-encode-wrap [lindex [time {binary encode base64 -maxlen 76 $data} 20] 0]"
