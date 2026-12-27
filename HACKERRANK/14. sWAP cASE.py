s = 'string.Com.buCaoTheiiiiiiiiiiiiiiiUUUUUUUUUUUUUUUIIIIIiiiiiiii'

new_s=''
for i in s:
    if i.islower():
        new_s = new_s+i.upper()
    else:
        new_s = new_s+i.lower()
print(new_s)