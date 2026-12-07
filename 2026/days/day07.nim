import ../day_tasks
import std/[sequtils, strformat, strutils, deques, tables, sugar]


proc findCoords(lines: seq[string], withMutation: bool): Table[string, (int, int)] =
  var
    q = lines.toDeque()
    coords = initTable[string, (int, int)]()
    seen = initCountTable[string]()
    n = lines.len()

  while q.len() > 0:
    let
      curr = q.popFirst()
      parts = curr.split(' ')

    # for coordinates that are not possible to evaluate
    if seen[curr] >= n:
      continue

    case parts[2]
    of "at":
      let subParts = parts[3].split(',').map(x => parseInt(x))
      coords[parts[0]] = (subParts[0], subParts[1])
    of "between":
      if withMutation:
        discard
      else:
        if not (coords.contains(parts[3]) and coords.contains(parts[5])):
          q.addLast(curr)
          seen.inc(curr)
        else:
          coords[parts[0]] = (
            (coords[parts[3]][0] + coords[parts[5]][0]).div(2),
            (coords[parts[3]][1] + coords[parts[5]][1]).div(2),
          )
    else:
      if withMutation:
        discard
      else:
        if not coords.contains(parts[4]):
          q.addLast(curr)
          seen.inc(curr)
        else:
          let subParts = parts[2].split(',').map(x => parseInt(x))
          coords[parts[0]] = (
            coords[parts[4]][0] + subParts[0],
            coords[parts[4]][1] + subParts[1],
          )

  return coords


proc part1*(lines: seq[string], day: int) =
  let
    coords = findCoords(lines, false)
    shovelCoords = coords["SHOVEL"]
  echo &"You can find the SHOVEL at {shovelCoords}"


proc part2*(lines: seq[string], day: int) =
  let
    coords = findCoords(lines, true)
  let shovelCoords = coords["X"]

  echo &"You can find the X at {shovelCoords}"


tasks["day07_1"] = part1
tasks["day07_2"] = part2
