# The bench of string map with several keys on text with few matches.
# One line for each case: NAME MICROSECONDS.
set text [string repeat "The quick brown fox jumps over the lazy dog. 0123456789\n" 20000]
puts "map-2-keys [lindex [time {string map {& &amp; < &lt;} $text} 5] 0]"
puts "map-5-keys [lindex [time {string map {& &amp; < &lt; > &gt; \" &quot; ' &#39;} $text} 5] 0]"
puts "map-5-keys-nocase [lindex [time {string map -nocase {& &amp; < &lt; > &gt; \" &quot; ' &#39;} $text} 5] 0]"
puts "map-1-key [lindex [time {string map {fox cat} $text} 5] 0]"
