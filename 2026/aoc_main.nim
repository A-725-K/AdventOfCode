import std/[cmdline, macros, os, sequtils, strformat, sugar, strutils]

from std/syncio import readFile

import day_tasks


macro importAllDays(dir: static string) =
  result = newStmtList()
  for f in staticExec(&"find {dir} -type f").splitLines():
    assert f.startsWith("./") and f.endsWith(".nim")
    # exclude ./ in the beginning and .nim at the end
    result.add parseStmt(&"import {f[2..<f.len()-4]}")


proc checkCliParams(argv: seq[string]) =
  if
    argv.len() == 1 and (
      argv[0] == "-h" or
      argv[0] == "--help" or
      argv[0] == "-?"
    ):
    echo "Usage: nim c -r aoc_main.nim <DAY: 1|..|25 <PART: 1|2> [<FILENAME|SIZE: small|big>]"
    quit(QuitSuccess)

  if argv.len == 0 or argv.len > 3:
    echo "Expecting 2 or 3 arguments: <DAY: 1|..|25> <PART: 1|2> [<FILENAME|SIZE: small|big>]"
    quit(QuitFailure)


proc main() =
  let argv = commandLineParams()
  checkCliParams(argv)

  var
    day, part: int
    inputFilename, srcFilename, taskKey, dayStr: string

  try:
    day = parseInt(argv[0])
    if day < 1 or day > 25:
      echo "Select the correct day between 1 and 25: ", day
      quit(QuitFailure)
  except:
    echo "Expecting a number, got: ", argv[0]
    quit(QuitFailure)

  try:
    part = parseInt(argv[1])
    if part < 1 or part > 2:
      echo "Decide if you want to run part 1 or 2: ", part
      quit(QuitFailure)
  except:
    echo "Expecting a number, got: ", argv[1]
    quit(QuitFailure)

  dayStr =
    if day < 10: &"day0{day}"
    else: &"day{day}"

  inputFilename =
    &"inputs/{dayStr}/" & (
      if argv.len == 3:
        case argv[2]:
        of "small": "mini_input"
        of "big": "input"
        else: &"{argv[2]}"
      else:
        "mini_input"
    )

  srcFilename = &"days/{dayStr}.nim"
  taskKey = &"{dayStr}_{part}"

  var lines = readFile(inputFilename)
    .splitLines(keepEol=false)
    # .filter(s => not isEmptyOrWhitespace(s))

  if taskKey notin tasks:
    echo &"This tasks has not been registered yet: {taskKey}"
    quit(QuitFailure)

  # Execute the code for the daily task
  tasks[taskKey](lines, day)


importAllDays("./days")
main()
