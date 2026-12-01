import ../day_tasks
import std/[strformat, tables]
from std/strutils import parseInt
from std/sequtils import foldl, toSeq


proc getFreq(lines: seq[string]): CountTable[int] =
  var idsFreq: CountTable[int]

  for l in lines:
    let n = parseInt(l)
    idsFreq.inc(n)

  return idsFreq


proc part1*(lines: seq[string], day: int) =
  var idsFreq = getFreq(lines)
  var mostFreq = 1
  for i in 0..<3:
    let (n, _) = idsFreq.largest()
    mostFreq *= n
    idsFreq.del(n)

  echo &"The product of the 3 most frequent IDs is {mostFreq}"


proc part2*(lines: seq[string], day: int) =
  var idsFreq = getFreq(lines)

  while idsFreq.len() > 3:
    let (n, _) = idsFreq.largest()
    idsFreq.del(n)

  let leastFreq = foldl(toSeq(idsFreq.keys()), a * b, 1)
  echo &"The product of the 3 least frequent IDs is {leastFreq}"


tasks["day01_1"] = part1
tasks["day01_2"] = part2
