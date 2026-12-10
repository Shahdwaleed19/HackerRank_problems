n,m=map(int,input().split())
for i in range(n):
    if(i<n//2):
        print('-'*((m-(3*(i+(i+1))))//2)
        +('.|.'*(((i+1)*2)-1))
        +'-'*((m-(3*(i+(i+1))))//2))
    elif(i>n//2):
        print('-'*(3*(i-(n//2)))
        +('.|.'*(2*(n-i)-1))
        +'-'*(3*(i-(n//2))))
    else:
        print('WELCOME'.center(m, '-'))

 # Simple solution
# Enter your code here. Read input from STDIN. Print output to STDOUT
n,m=map(int,input().split())

for i in range(n):
    if(i<n//2):
        x='.|.'*((i*2)+1)
        x = x.center(m,'-')
        print(x)
    elif(i>n//2):
        x='.|.'*(2*(n-i)-1)
        x=x.center(m,'-')
        print(x)
    else:
        print('WELCOME'.center(m,'-'))
