def print_formatted(number):
    # your code goes here
    width = len(bin(number)[2:])
    for i in range(1,number+1):
        formats = [str(i),oct(i)[2:],hex(i)[2:].upper(),bin(i)[2:]]
        print(' '.join(f.rjust(width) for f in formats))
if __name__ == '__main__':
    n = int(input())
    print_formatted(n)
