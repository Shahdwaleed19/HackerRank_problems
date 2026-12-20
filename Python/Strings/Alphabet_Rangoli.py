def print_rangoli(size):
    # your code goes here
    alpha = ['a','b','c','d','e','f','g',
             'h','i','j','k','l','m','n',
             'o','p','q','r','s','t','u',
             'v','w','x','y','z']
    width = (size*4)-3
    height = (size*2)-1
    
    for i in range(1,height+1):
        lvl = min(i,(size*2)-i)
        letters = alpha[size-lvl:size]
        letters = letters[::-1]+letters[1:]
        row = '-'.join(letters)
        print(row.center(width,'-'))
        
if __name__ == '__main__':
    n = int(input())
    print_rangoli(n)
