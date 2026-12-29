10 for y = 0 to 15
20   for x = 0 to 15
30     let a = x
40     let b = y
50     let f = 1
60     for i = 0 to 3
70       if (a % 2) * (b % 2) = 1 then let f = 0
80       let a = a / 2
90       let b = b / 2
100    next i
110    if f = 1 then print \"#\"
120    if f = 0 then print \".\"
130  next x
140 next y
150 end\n";
