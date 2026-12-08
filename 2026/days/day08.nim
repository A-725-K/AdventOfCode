import ../day_tasks
import std/[strformat, strutils, tables]

type PasswordGenerator = object
  seed: string
  startIdx: int64
  pwdLen: int64


proc getSeedAndparams(lines: seq[string], complex: bool): PasswordGenerator =
  result.seed = lines[0].split(' ')[1]
  result.startIdx = parseInt(lines[1].split(' ')[2]) + (
    if complex: 100000000000000
    else: 0
  )
  result.pwdLen = parseInt(lines[2].split(' ')[2])


proc reverse(s: string): string =
  for i in countdown(s.len()-1, 0):
    result.add(s[i])


proc part1*(lines: seq[string], day: int) =
  let pwgen = getSeedAndparams(lines, false)
  var
    s = pwgen.seed
    round = 0

  while s.len() < pwgen.startIdx+pwgen.pwdLen+1:
    s.add(reverse(s[round..round*2]))
    round.inc()

  let password = s[pwgen.startIdx-1..<pwgen.startIdx+pwgen.pwdLen-1]
  echo &"The password is {password}"


proc findOrigin(idx, seedLen: int64): int64 =
  var
    round = 0
    sLen = seedLen
    idxS = (-1, -1)
    cIdx = (-1, -1)

  while true:
    if sLen > idx:
      break
    cIdx = (round, round*2+1)
    round.inc()
    idxS = (sLen, sLen+round)
    sLen += round

  let
    delta = idx - idxS[0]
    actualIdx = cIdx[1] - delta - 1

  # echo "idx=", idx
  # echo "idxs=", idxS
  # echo "cidx=", cIdx
  # echo "round=", round
  # echo "sLen=", sLen
  # echo "delta=", delta
  # echo "actualIdx=", actualIdx
  # echo "---\n"

  if actualIdx >= 0 and actualIdx < seedLen:
    return actualIdx
  return findOrigin(actualIdx, seedLen)


proc part2*(lines: seq[string], day: int) =
  let pwgen = getSeedAndparams(lines, true)
  var password = ""

  for pwi in 0..<pwgen.pwdLen:
    let idx = findOrigin(pwgen.startIdx+pwi-1, pwgen.seed.len())
    # echo ">>>> pwi=", pwi, " ==> ", pwgen.seed[idx]
    password.add(pwgen.seed[idx])

  echo &"The password is {password}"


tasks["day08_1"] = part1
tasks["day08_2"] = part2
