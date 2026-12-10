# Lesson Learned
This file is a reminder for myself to understand what I did not know
when solving the AoC challenges, and how can I improve myself next
time I will face a similar problem. As well as some noticeable facts that
happened during the AoC.

# Day 10
This day drained completely my energies! I solved part 1 basically at the first try,
with the BFS algorithm I came up with. Then I started to tackle the second, and while
I thought it wouldn't have been too difficult I was completely wrong! Or well, not
entirely, but boy if it took me long enough to realize what I was doing wrong... First
I started with a generalization of the algorithm used in part 1, but soon enough I
realized that was not the correct approach to get to the solution in a reasonable amount
of time (and space). Then I started investigating a new possibility using the previous
visited cell to avoid looping between the same two nodes, but I didn't get far with that
idea. Eventually I realised some form of `A*` was needed to find the correct answer and,
while finding the heuristic was surprisingly simple, the implementation was where I spent
most of the time. I made one silly mistake, but it took me several hours of debugging to
found it. When the search of `A*` reach the goal, it finds already the optimal solution,
because at each step the algorithm choose the sub-optimal next element. So when the exit
condition is satisfied it is fine to terminate the algorithm (`break`). What I did
instead was to `continue` the research in the hope to get to a better result. The code
ran for ~1.5h and eventually got killed by the OOM killer :(. In the meantime I tried many
different heuristics, tried to add useless memoization tables or similar mechanisms to
microptimize the code, while the problem was much bigger and subtle at the same time.
Anyhow, somehow I managed to finish it, and it gave me some hope! Almost there!

# Day 8
This is amazing! I didn't expect to be able to solve entirely on my own a problem in
an advanced phase of AoC :) The first star was very easy to obtain, just a matter of
producing a long enough string following the rules, and checking the correct indexs. EZ.
The second half initially scared me, when I saw that 10^13 factor I didn't know how to
approach it. I didn't even tried to generate such a string, it takes 2sec of basic math
to understand that it would not be feasible to compute, even by using the entirety of the
RAM existing on the planet. So the only possibility is to reverse-engineer the index that
produced the character far away in the string. The generation algorithm can be inverted to
some extent, so that we know exactly what interval of indices was used to produce a piece
of the string at a higher range (+ the reverse process). I wrote down the process on paper
and did some small experiments with *waaaaaay* shorter strings, using the same seed of the
example, so I could verify more easily the results. After several off-by-one adjustments in
various parts of my algorithm, I managed to crack the code and execute in almost instant
time. Incredible!

# Day 7
TODO ...

# Day 6
TODO ...

# Day 5
What a day! This was so far the weirdest for this year. I was able to complete it
in a timely way, with an algorithm that I am almost sure it is the optimal, but for
some reason, when I tried on a different input, I got bitten by a subtle bug in the,
embarassingly enough, `[A]` operation, that was simply appending to the current value
a character. But for more info, read the comment in the code :) Semi-happy!

# Day 4
I hit the first wall after only 4 days, amazing! :( I literally couldn't come up
with any solution for the first half of the riddle. I was thinking to use some kind
of `sliding-window` algorithm, but couldn't really figure out how to implement it.
In addition, few of the solution I came up with were miserably failing on slightly
more elaborate test cases. Eventually I resorted to a video from the Youtube channel
of [@chrisbiscardi](https://www.youtube.com/@chrisbiscardi), a fellow Rustacean who
made a great video where he details a very simple and elegant solution. The idea is
to grow sequences from the beginning of the barcode and identify any colliding overlap.
After his explaination, writing the code was quite immediate, just needed to be
careful in checking boundaries especially when verifying the last bit of the string,
and using a set to determine the "easy" case where there is only one character readable
in the barcode. The second part, surprisingly was basically given for free. Ouch!

# Day 3
Today I was presented with a nice grid problem! Very straightforward the part 1,
with just a small precaution to boundaries checks, but quite simple. The second
one required some very simple math to figure out, slightly more complex to implement
but, all in all I got it almost immediately. So far so good!

# Day 2
I would've never been able to solve this problem if I wouldn't been exposed to
past few years. The only struggle I had, besides some minor quirks with the
new language (ndr I really enjoy Nim), was in part 2 to initialize the queue
because, as always, I haven't read carefully that the initial state was always
the color "r". After realizing that, it was all downhill, and the solution is
pretty compact and not so long in term of lines of code. Satisfied!

# Day 1
Slow start for this year AoC! I decided to pick up Nim as my weapon this time,
I kinda of like its syntax, and seems pretty stable and mature now in its development.
I have already learned a lot, I did not know the existence of the `CountTable` which
seems exactly been invented for today's problem :) Of course I didn't already go for
the most optimized solution, but it was only to start the engine! Let's go!

# Results:
|Day|Stars|
|---|---|
|1|$\textcolor{gold}{\textsf{**}}$|
|2|$\textcolor{gold}{\textsf{**}}$|
|3|$\textcolor{gold}{\textsf{**}}$|
|4|$\textcolor{gold}{\textsf{**}}$|
|5|$\textcolor{gold}{\textsf{**}}$|
|6|$\textcolor{silver}{\textsf{*}}$|
|7|$\textcolor{silver}{\textsf{*}}$|
|8|$\textcolor{gold}{\textsf{**}}$|
|9||
|10|$\textcolor{gold}{\textsf{**}}$|
|11||
|12||
