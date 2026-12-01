def swap_case(s):
    r=''
    for i in range(len(s)):
        if s[i]==s[i].lower():
            r=r+ s[i].upper()
        elif s[i]==s[i].upper():
            r=r+ s[i].lower()
        else:
            r=r+s[i]
    return r

if __name__ == '__main__':
    s = input()
    result = swap_case(s)
    print(result)
