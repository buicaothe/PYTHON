n = int(input('- Enter an integer number n ='))
a = []
def check_prime(x):
    b = 0
    for j in range(2,x):
        if x%j==0: 
            b=b+1
    if b == 0:
        return True
    return False


for i in range(2,n+1):
    if check_prime(i) == True:
        a.append(i)

print(f'- List of prime numbers from 2 to {n}:\n',a)