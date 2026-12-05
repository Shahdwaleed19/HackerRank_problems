#!/bin/python3

import math
import os
import random
import re
import sys
from collections import Counter
if __name__ == '__main__':
    s = input()
    ch = Counter(s)
    for k,v in sorted(ch.items(),key=lambda x:(-x[1],x[0]))[:3]:
        print(f'{k} {v}')
    
