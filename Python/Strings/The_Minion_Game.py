def minion_game(string):
    # your code goes here
    l = len(string)
    Kevin = 0
    Stuart = 0
    for i in range(l):
        if(string[i] in 'AEOUI'):
            Kevin+= l-i
        else:
            Stuart+= l-i
    if(Kevin>Stuart):
        print(f'Kevin {Kevin}')
    elif(Stuart>Kevin):
        print(f'Stuart {Stuart}')
    else:
        print('Draw')
                

if __name__ == '__main__':
    s = input()
    minion_game(s)
