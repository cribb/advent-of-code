# Advent of Code

## Day 03: Notes

- I used Octave/MATLAB for this one. Porting it to python should relatively painless with numpy. If I find time I may try it. I relied on the 2D-matrix approach AFTER the second part (rotation) became part of the computation. Before that, addressing a linearized matrix worked well enough.

- This solution is brute-force and because of all of the possibilities/kernel checks it's SLOWWWW, like desiring blunt-force trauma while you're waiting slow. But it works. "Premature optimization is the root of all evil," or some such example of the "all-evil roots."

- In my head, some kind of 2D convolution kernel approach reared its head as an option (and likely much faster), but it's been a while since I've dug through that low-level signal manipulation, so brute force it became.

## Solution

```
  Part 1:  334
  Part 2: 1620
```
