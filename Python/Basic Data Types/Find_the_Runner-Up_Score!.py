if __name__ == '__main__':
    n = int(input())
    arr = map(int, input().split())
    l=list(arr)
    l.sort(reverse=True)
    l = list(dict.fromkeys(l))
    print(l[1])
    
