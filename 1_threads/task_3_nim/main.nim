import std/strformat

type
  Pixel = object
    r, g, b: uint8
  TaskRange = object
    startIdx, endIdx: int

const
  N = 8
  NumThreads = 2

var
  pixels: array[N, Pixel] = [
    Pixel(r: 255, g: 0, b: 0),
    Pixel(r: 0, g: 255, b: 0),
    Pixel(r: 0, g: 0, b: 255),
    Pixel(r: 255, g: 255, b: 255),
    Pixel(r: 120, g: 60, b: 200),
    Pixel(r: 10, g: 20, b: 30),
    Pixel(r: 200, g: 150, b: 100),
    Pixel(r: 50, g: 180, b: 90)
  ]
  gray: array[N, float]

proc convertRange(rng: TaskRange) {.thread.} =
  for i in rng.startIdx ..< rng.endIdx:
    let p = pixels[i]
    gray[i] = 0.3 * float(p.r) + 0.59 * float(p.g) + 0.11 * float(p.b)

var threads: array[NumThreads, Thread[TaskRange]]
let chunkSize = N div NumThreads

for t in 0 ..< NumThreads:
  let s = t * chunkSize
  let e = if t == NumThreads - 1: N else: s + chunkSize
  createThread(threads[t], convertRange, TaskRange(startIdx: s, endIdx: e))

joinThreads(threads)

for i in 0 ..< N:
  echo fmt"Пиксель {i}: RGB({pixels[i].r}, {pixels[i].g}, {pixels[i].b}) -> Gray = {gray[i]:.2f}"
