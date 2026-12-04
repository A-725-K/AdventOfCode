import ../day_tasks
import std/[strformat, sequtils, sugar, sets]


proc computeCost(barcode: string): int =
  let
    onlyOneChar = barcode.filter(c => c != '?').toHashSet().len() <= 1
    n = barcode.len()

  # if all characters are ? or there is only 1 valid character, we can choose any randomly or repeat that one
  if onlyOneChar:
    return 1

  # start with sub-sequences of size at least 2
  var
    minInstructionLen = barcode.len()
    instruction = ""
    valid = true

  for instructionSize in 1..<n:
    instruction = barcode[0..instructionSize]
    valid = true

    block next_instr:
      # try to match every substring of increasing size with the rest of the string and avoid conflicting substrings
      for i in countup(0, n, instructionSize+1):
        # echo &"subS={subS} -- i={i} -- barcode={barcode[i..min(n-1,i+sz)]}"
        for j in 0..instructionSize:
          # the last chunk could be shorter than subS, eg. subS="abc" barcode="abca" last="a"
          if i+j >= n: continue
          if barcode[i+j] == '?': continue
          if instruction[j] == '?': instruction[j] = barcode[i+j]
          if instruction[j] != barcode[i+j]:
            valid = false
            break next_instr

    if valid:
      minInstructionLen = instructionSize+1
      break

  return minInstructionLen


proc part1*(lines: seq[string], day: int) =
  let totalInstructions = lines.foldl(a + computeCost(b), 0)
  echo &"The total number of required instructions is {totalInstructions}"


proc part2*(lines: seq[string], day: int) =
  let totalInstructions = computeCost(lines.foldl(a & b, ""))
  echo &"The total number of required instructions is {totalInstructions}"


tasks["day04_1"] = part1
tasks["day04_2"] = part2
