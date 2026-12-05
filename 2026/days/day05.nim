import ../day_tasks
import std/[re, strformat, strutils, sets, deques, sequtils]


type
  OpType = enum
    Oadd, Omul, Odiv, Oswap, Ooct, Obksp
  Op = object
    kind: OpType
    op1*: int
    op2*: int


proc parseCommands(line: string): seq[Op] =
  for cmd in line.split(" "):
    if match(cmd, re"\[[0-9]\]"):
      result.add(Op(kind: Oadd, op1: parseInt(cmd[1..1])))
    elif match(cmd, re"\[\*[0-9]\]"):
      result.add(Op(kind: Omul, op1: parseInt(cmd[2..2])))
    elif match(cmd, re"\[/[0-9]\]"):
      result.add(Op(kind: Odiv, op1: parseInt(cmd[2..2])))
    elif match(cmd, re"\[[0-9]->[0-9]\]"):
      result.add(Op(kind: Oswap, op1: parseInt(cmd[1..1]), op2: parseInt(cmd[4..4])))
    elif match(cmd, re"\[oct\]"):
      result.add(Op(kind: Ooct))
    elif match(cmd, re"\[bksp\]"):
      result.add(Op(kind: Obksp))
    else:
      quit("Unknown op")


proc executeOp(op: Op, currentValue: string): string =
  case op.kind
  of Oadd:
    #[
      This is weird... on some inputs it works, but I guess the idea was
      to approach the executeOp proc to work with integers instead of
      strings. Corner case: "0" op [6] -> "06" should be instead "6"
    ]#
    let n = parseInt(&"{currentValue}{op.op1}")
    &"{n}"
  of Omul:
    &"{parseInt(currentValue) * op.op1}"
  of Odiv:
    &"{parseInt(currentValue).div(op.op1)}"
  of Oswap:
    currentValue.replace(&"{op.op1}", &"{op.op2}")
  of Ooct:
    var n = parseInt(currentValue).toOct(10)
    removePrefix(n, '0')
    if n == "": "0" else: n
  of Obksp:
    if currentValue.len() <= 1:
      return "0"
    currentValue[0..<currentValue.len()-1]


proc pressButtons(commandsSpec:string, only3: bool): int =
  let commands = parseCommands(commandsSpec)
  var
    results = initHashSet[int]()
    q = [("0", 0)].toDeque()

  while q.len() > 0:
    let curr = q.popFirst()
    if only3:
      if curr[1] > 3:
        continue
    else:
      if curr[0].len() > 4 or results.contains(parseInt(curr[0])):
        continue

    results.incl(parseInt(curr[0]))
    for nextOp in commands:
      let nextVal = executeOp(nextOp, curr[0])
      q.addLast((nextVal, curr[1]+1))

  return results.toSeq().foldl(a + b)


proc part1*(lines: seq[string], day: int) =
  let totalSum = pressButtons(lines[0], true)
  echo &"After 3 buttons at most have been presses, the sum of possible values is {totalSum}"


proc part2*(lines: seq[string], day: int) =
  let totalSum = pressButtons(lines[0], false)
  echo &"After all buttons have been presses, the sum of possible values is {totalSum}"


tasks["day05_1"] = part1
tasks["day05_2"] = part2
