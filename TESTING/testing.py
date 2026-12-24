list_of_input = []
list_of_familyname = []

for i in range(5):   
    parts = input().split()
    list_of_input.append(parts)
    list_of_familyname.append(list_of_input[i][0])

print('parts:\n', list_of_input)
print('command:\n', list_of_familyname)