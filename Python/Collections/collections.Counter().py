
from collections import Counter
n = int(input())
l = Counter(map(int,input().split()))
x = int(input())
s=0
for _ in range(x):
    size,price = map(int,input().split())
    if(l[size]>0):
        s = s+ price
        l[size]-=1
print(s)
