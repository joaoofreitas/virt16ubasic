10 let n = 3
20 let m = 1
30 for i = 1 to n
40   let m = m * 2
50 next i
60 for x = 1 to m - 1
70   let a = (x & (x - 1)) % 3
80   let b = ((x | (x - 1)) + 1) % 3
90   print "Move from", a, "to", b
100 next x
110 end
