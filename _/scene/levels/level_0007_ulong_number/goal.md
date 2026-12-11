Goal: What happens if we use 8 bytes ? and Why ? (mm game on earth)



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
