# check prime number
n = int(input('- Input any integer, n = '))
a = 0
b = []
for i in range(2,n):
    if n%i==0: 
        a=a+1
    else:
        b.append(i)
if a == 0:
    print(f'{n} is a prime number.')
else:
    print(f'{n} is not a prime number.')

print('- List of numbers not divisible by n:',b)

