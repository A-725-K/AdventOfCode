import ../day_tasks
import std/[
  strformat, sequtils, strutils, sugar, deques, sets, math, heapqueue
]

type Region = object
  rMap: seq[seq[char]]
  rows: int
  cols: int


proc parseRegions(lines: seq[string]): seq[Region] =
  let n = lines.len()
  var startRegion = 0
  for i in 0..<n:
    if i == n or lines[i] == "":
      result.add(Region(
        rMap: lines[startRegion..<i].map(l => l.toSeq()),
        rows: i-startRegion,
        cols: lines[startRegion].len(),
      ))
      startRegion = i+1


proc getRobotsAndShelters(region: Region): (seq[(int, int)], seq[(int, int)]) =
  var
    robots: seq[(int, int)]
    shelters: seq[(int, int)]

  for r in 0..<region.rows:
    for c in 0..<region.cols:
      if region.rMap[r][c] == '@':
        robots.add((r, c))
      elif region.rMap[r][c] == 'S':
        shelters.add((r, c))

  return (robots, shelters)


proc robotOnRock(region: Region, robots: seq[(int, int)]): bool =
  for coords in robots:
    if region.rMap[coords[0]][coords[1]] == '#':
      return true
  false


proc robotsArrived(robots, shelters: seq[(int, int)]): bool =
  zip(robots, shelters).all(proc (x: ((int, int), (int, int))): bool = x[0] == x[1])


proc saveRobot(region: Region, robot, shelter: (int, int)): int =
  var
    q = [(robot, 0)].toDeque()
    minLen = int.high()
    seen = initHashSet[(int, int)]()

  while q.len() > 0:
    let curr = q.popFirst()
    if robotsArrived(@[curr[0]], @[shelter]):
      minLen = min(minLen, curr[1])
      continue
    if curr[1] > minLen:
      continue
    if robotOnRock(region, @[curr[0]]):
      continue
    if seen.contains(curr[0]):
      continue
    seen.incl(curr[0])
    for i in [(0, 1), (0, -1), (1, 0), (-1, 0)]:
      q.addLast(((curr[0][0]+i[0], curr[0][1]+i[1]), curr[1]+1))

  minLen


# Tried different heuristics:
# - max/sum of Manhattan distances of each robot from goal
# - max/sum of distances of each robot from goal
proc computeDistance(region: Region, robots, shelters: seq[(int, int)], memo: TableRef): int =
  var maxDist = 0
  for rs in zip(robots, shelters):
    # maxDist = max(maxDist, (x[0][0]-x[1][0]).abs() + (x[0][1]-x[1][1]).abs())
    # maxDist += (x[0][0]-x[1][0]).abs() + (x[0][1]-x[1][1]).abs()
    # maxDist += memo[x[0]]
    if not memo.contains(rs[0]):
      memo[rs[0]] = saveRobot(region, rs[0], rs[1])
    maxDist = max(maxDist, memo[rs[0]])
  maxDist


type HeapObj = object
  positions: seq[(int, int)]
  currLen: int
  heuristic: int


proc `<`(a, b: HeapObj): bool =
  a.currLen + a.heuristic < b.currLen + b.heuristic


proc saveRobotsBroadcast(region: Region, robots, shelters: seq[(int, int)]): int =
  var
    minLen = int.high()
    seen = initTable[string, int]()
    memo = newTable[(int, int), int]()
    q = [
      HeapObj(
        positions: robots,
        currLen: 0,
        heuristic: computeDistance(region, robots, shelters, memo)
      )
    ].toHeapQueue()

  #[
    A* algorithm:
      - use an heuristic to determine at each step if it is worty
        to add an element to the queue to evaluate
  ]#
  while q.len() > 0:
    let curr = q.pop()

    if robotsArrived(curr.positions, shelters):
      minLen = curr.currLen
      break

    for i in [(0, 1), (0, -1), (1, 0), (-1, 0)]:
      var newRobots: seq[(int, int)]
      for j, robot in curr.positions:
        var newC = (robot[0]+i[0], robot[1]+i[1])
        if robotOnRock(region, @[newC]):
          newC = robot
        newRobots.add(newC)
      let
        dist = computeDistance(region, newRobots, shelters, memo)
        key = newRobots.map(x => &"{x}").join(" ")

      let existing =
        if seen.contains(key): seen[key]
        else: int.high()

      if curr.currLen+1 < existing:
        q.push(
          HeapObj(
            positions: newRobots,
            currLen: curr.currLen+1,
            heuristic: dist,
          )
        )
        seen[key] = curr.currLen+1

  if minLen == int.high(): quit("ERROR: did not find a solution")
  return minLen


proc saveRobotsInRegion(region: Region, broadcast: bool): int =
  let (robots, shelters) = getRobotsAndShelters(region)
  if broadcast:
    result = saveRobotsBroadcast(region, robots, shelters)
  else:
    result = zip(robots, shelters).foldl(a + saveRobot(region, b[0], b[1]), 0)


proc part1*(lines: seq[string], day: int) =
  let
    regions = parseRegions(lines)
    costOfRobotSafety = regions.foldl(a * saveRobotsInRegion(b, false), 1)
  echo &"The cost of saving robots is {costOfRobotSafety}"


proc part2*(lines: seq[string], day: int) =
  let
    regions = parseRegions(lines)
    costOfRobotSafety = regions.foldl(a * saveRobotsInRegion(b, true), 1)
  echo &"The cost of saving robots using broadcast messages is {costOfRobotSafety}"


tasks["day10_1"] = part1
tasks["day10_2"] = part2
