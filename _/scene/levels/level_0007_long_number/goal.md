Goal: What happens if we use 8 bytes ? and Why ? (mm game on earth)

Note: We can not deal with ulong in godot, because Godot has only a int 64 bit format.



Common UART baud rates
Baud rate	Time per bit
9,600	104.17 µs
19,200	52.08 µs
57,600	17.36 µs
115,200	8.68 µs

Unit	Equivalent
1 second (s)	1,000 ms
1 millisecond (ms)	1,000 µs
1 microsecond (µs)	1,000 ns
1 nanosecond (ns)	0.001 µs


9,460,730,472,580,800,000



--------

Max value of integer
2147483647 int
4294967295 uint

Circonference of earth
40075000000 mm
4007500000  cm
400750000   m

A drone that move on earth is impossible with integer

You can use uint if you use cm precision
But you must use long/ulong if you want to make that kind of game.

Note:
- Graphic card like int and not long that a problem for this kind of game.
- Game engine use float make bug the engine in most of the feature at it limit
