
# Enter integer 2 <= n <= 10
# -100 <= A[i] <= 100

while True:
    raw = input('- Enter an integer from 2 to 10, n = ').strip()
    try:
        n = int(raw)
        if 2 <= n <= 10:
            break
        print('The numbers should be between 2 and 10! Please re-type:')
    except ValueError:
        try:
            float(raw)
            print('Not an Integer (float is not allowed)!!!!!')
        except ValueError:
            print('Not a NUMBER!!!!!')

while True:
    try:
        print('- Enter A[i] from -100 to 100 separated by space: A[i] =')
        arr = map(int, input().split())
        list_arr = list(arr)
        if len(list_arr) == n:
            break
        print(f'A[i] should be containe {n} numbers!')
    except ValueError:
        print('Not a NUMBER!!!!!')

set_arr = sorted(set(list_arr))
print('- The Runner-Up Score is:',set_arr[-2])