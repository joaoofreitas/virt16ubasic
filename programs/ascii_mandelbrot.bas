10 for y = 0 to 15
20   for x = 0 to 15
30     let c = (x - 10) * 20
40     let d = (y - 7) * 20
50     let a = c
60     let b = d
70     let i = 0
80     let q = a * a / 100
90     let r = b * b / 100
100    if q + r > 400 then goto 150
110    let b = 2 * a * b / 100 + d
120    let a = q - r + c
130    let i = i + 1
140    if i < 15 then goto 80
150    if i = 15 then print \"#\"
160    if i < 15 then print \".\"
170  next x
190 next y
200 end
