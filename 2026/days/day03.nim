import ../day_tasks
import std/[strformat, sequtils]


proc parseForest(lines: seq[string]): seq[seq[char]] =
  for line in lines:
    result.add(line.items.toSeq)


proc isSquare(forest: seq[seq[char]], n, r, c1, c2: int): bool =
    forest[r][c1] == '#' and forest[r][c2] == '#' and
    r+(c2-c1) < n and
    forest[r+(c2-c1)][c1] == '#' and forest[r+(c2-c1)][c2] == '#'


proc inMap(p: (int, int), n: int): bool =
  p[0] >= 0 and p[0] < n and p[1] >= 0 and p[1] < n


proc countRotatedSquares(forest: seq[seq[char]], n, r, c1, c2: int): int =
  if isSquare(forest, n, r, c1, c2):
    result.inc()

  #[
    check the whole column, probably can be optimized to check
    until some certain row because at some point the square is
    deformed and clearly not fitting in the map... anyway :)
  ]#
  for otherRow in r+1..<n-1:
    if forest[otherRow][c2] == '#':
      let
        deltaRow = otherRow - r
        deltaCol = c2 - c1
        sq1 = (r, c1)
        sq2 = (otherRow, c2)
        sq3 = (otherRow + deltaCol, c2 - deltaRow)
        sq4 = (r + deltaCol, c1 - deltaRow)
      if not (inMap(sq3, n) and inMap(sq4, n)): continue
      if
        forest[sq1[0]][sq1[1]] == '#' and forest[sq2[0]][sq2[1]] == '#' and
        forest[sq3[0]][sq3[1]] == '#' and forest[sq4[0]][sq4[1]] == '#':
        result.inc()


proc countSquares(forest: seq[seq[char]], rotated: bool): int =
  let n = forest.len()
  for r, row in forest:
    if r == n-1: break
    for c, col in row:
      if col == '.': continue
      for otherCorner in c+1..<n:
        if rotated:
          result.inc(countRotatedSquares(forest, n, r, c, otherCorner))
        else:
          if row[otherCorner] == '.': continue
          if isSquare(forest, n, r, c, otherCorner):
            result.inc()


proc part1*(lines: seq[string], day: int) =
  let
    forest = parseForest(lines)
    squares = countSquares(forest, false)

  echo &"In the forest there are {squares} squares of trees"


proc part2*(lines: seq[string], day: int) =
  let
    forest = parseForest(lines)
    squares = countSquares(forest, true)

  echo &"In the forest there are {squares} rotated squares of trees"


tasks["day03_1"] = part1
tasks["day03_2"] = part2
