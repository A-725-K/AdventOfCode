import ../day_tasks
import std/[strformat, sequtils, strutils, tables, sugar, deques, sets]


#[
  Solution for part 1 inspired by: # https://codeforces.com/blog/entry/17974
]#

proc buildGraph(edges: seq[string]): (Table[int, seq[int]], Table[int, int]) =
  var
    g: Table[int, seq[int]]
    mapping: Table[int, int]
    idx = 0

  for edge in edges:
    let parts = edge.split(",")
    let firstTwoNodes = parts[0].split('-').map(x => parseInt(x))
    if not mapping.contains(firstTwoNodes[0]):
      mapping[firstTwoNodes[0]] = idx
      idx.inc()
    for otherNode in firstTwoNodes[1..1].concat(parts[1..<parts.len()].map(x => parseInt(x))):
      if not mapping.contains(otherNode):
        mapping[otherNode] = idx
        idx.inc()
      if g.contains(mapping[firstTwoNodes[0]]):
        g[mapping[firstTwoNodes[0]]].add(mapping[otherNode])
      else:
        g[mapping[firstTwoNodes[0]]] = @[mapping[otherNode]]
      if g.contains(mapping[otherNode]):
        g[mapping[otherNode]].add(mapping[firstTwoNodes[0]])
      else:
        g[mapping[otherNode]] = @[mapping[firstTwoNodes[0]]]

  return (g, mapping)

proc buildGraphNoMapping(edges: seq[string]): Table[int, seq[int]] =
  var
    g: Table[int, seq[int]]

  for edge in edges:
    let parts = edge.split(",")
    let firstTwoNodes = parts[0].split('-').map(x => parseInt(x))
    for otherNode in firstTwoNodes[1..1].concat(parts[1..<parts.len()].map(x => parseInt(x))):
      if g.contains(firstTwoNodes[0]):
        g[firstTwoNodes[0]].add(otherNode)
      else:
        g[firstTwoNodes[0]] = @[otherNode]
      if g.contains(otherNode):
        g[otherNode].add(firstTwoNodes[0])
      else:
        g[otherNode] = @[firstTwoNodes[0]]

  return g


proc distanceBetweenTwoNodes(
  g: Table[int, seq[int]],
  startN: int, endN: int,
  memory: TableRef[string, int]
): int =
  var key = &"{startN}+{endN}"
  if memory.contains(key):
    return memory[key]
  key = &"{endN}+{startN}"
  if memory.contains(key):
    return memory[key]

  var
    q = [(startN, 0)].toDeque()
    minLen = int.high()
    visited = initHashSet[int]()

  while q.len() > 0:
    let curr = q.popFirst()

    if curr[0] == endN:
      minLen = min(minLen, curr[1])
      continue
    if visited.contains(curr[0]):
      continue
    visited.incl(curr[0])
    if curr[1] > minLen:
      continue
    for adj in g[curr[0]]:
      q.addLast((adj, curr[1]+1))

  memory[key] = minLen
  return minLen


# Floyd-Warshall
proc computeDistances(g: Table[int, seq[int]]): seq[seq[int]] =
  let n = g.len()
  var
    distances: seq[seq[int]]
    memory = newTable[string, int]()

  for i in 0..<n:
    var row: seq[int]
    for j in 0..<n:
      row.add(distanceBetweenTwoNodes(g, i, j, memory))
    distances.add(row)

  for k in 0..<n:
    for j in 0..<n:
      for i in 0..<n:
        distances[i][j] = min(distances[i][j], distances[i][k] + distances[k][j])

  return distances


proc getCenterOfGraph(
  g: Table[int, seq[int]],
  distances: seq[seq[int]],
  mapping: Table[int, int]
): int =
  var
    eccentricity: seq[int]
    radius = int.high()
    n = g.len()

  for i in 0..<n:
    eccentricity.add(-1)

  for i in 0..<n:
    for j in 0..<n:
      eccentricity[i] = max(eccentricity[i], distances[i][j])

  for ecc in eccentricity:
    radius = min(radius, ecc)

  var center = -1
  for i, ecc in eccentricity:
    if ecc == radius:
      center = i
      break

  if center == -1: return center

  for orig, idx in mapping:
    if idx == center:
      return orig

  # some issue with mapping...
  return -1



proc part1*(lines: seq[string], day: int) =
  let
    (g, mapping) = buildGraph(lines)
    distances = computeDistances(g)
    center = getCenterOfGraph(g, distances, mapping)

  echo &"The center of the grid is the light with ID: {center}"

proc part2*(lines: seq[string], day: int) =
  let g = buildGraphNoMapping(lines)
  # echo g[1], "\n", g[2], "\n", g[3], "\n", g[2026]
  for k, v in g:
    echo &"{k}: {v}"


tasks["day06_1"] = part1
tasks["day06_2"] = part2
