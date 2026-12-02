import ../day_tasks
import std/[strformat, tables, deques, sequtils]

# From each color of the pattern, find the distance to each every other color
proc computeDistances(pattern: string): Table[char, Table[char, int]] =
  let n = len(pattern)
  var distances = initTable[char, Table[char, int]]()
  for i, color in pattern:
    for other in pattern:
      var
        dist = 0
        idx = i
      while true:
        if pattern[idx] == other:
          if not distances.hasKey(color):
            distances[color] = initTable[char, int]()
          distances[color][other] =
            if color == other: n
            else: dist
          break
        dist += 1
        idx = (idx+1) mod n
  return distances


proc part1*(lines: seq[string], day: int) =
  let
    program = lines[0]
    pattern = "roygbv"
    distances = computeDistances(pattern)

  var
    currentState = 'r'
    totalDistance = 0

  for instruction in program:
    totalDistance += distances[currentState][instruction]
    currentState = instruction

  echo &"The distance the robot travels after executing the program is {totalDistance} steps"


proc part2*(lines: seq[string], day: int) =
  let
    program = lines[0]
    pattern = "roygbv"
    n = pattern.len()
    distances = computeDistances(pattern)
    instrFreq = program.toCountTable()
    availableKeys = instrFreq.len()

  var
    rearrangedDist = -1
    q = [("r", instrFreq['r'] * n)].toDeque()

  while q.len() != 0:
    let curr = q.popFirst()

    if curr[0].len() == availableKeys:
      rearrangedDist = max(rearrangedDist, curr[1])
      continue

    #[
      The longest distance we can traverse is from one color to itself, so
      pack together all the same characters before picking up the next one
      we haven't visit yet
    ]#
    for color in instrFreq.keys():
      if curr[0].count(color) == 0:
        q.addLast((&"{curr[0]}{color}", curr[1] + distances[curr[0][^1]][color] + (instrFreq[color]-1)*n))

  echo &"After rearranging the program the robot can travel {rearrangedDist} steps"


tasks["day02_1"] = part1
tasks["day02_2"] = part2
