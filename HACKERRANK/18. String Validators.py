# s = input()
# def check_alnum(string):
#     a = 0
#     for i in string:
#         if i.isalnum():
#             a = a+1
#     if a == 0: return print(False)
#     return print(True)
# def check_alpha(string):
#     a = 0
#     for i in string:
#         if i.isalpha():
#             a = a+1
#     if a == 0: return print(False)
#     return print(True)

# def check_digit(string):
#     a = 0
#     for i in string:
#         if i.isdigit():
#             a = a+1
#     if a == 0: return print(False)
#     return print(True)

# def check_lower(string):
#     a = 0
#     for i in string:
#         if i.islower():
#             a = a+1
#     if a == 0: return print(False)
#     return print(True)

# def check_upper(string):
#     a = 0
#     for i in string:
#         if i.isupper():
#             a = a+1
#     if a == 0: return print(False)
#     return print(True)


# check_alnum(s)
# check_alpha(s)
# check_digit(s)
# check_lower(s)
# check_upper(s)

# OPTION 2: 
s = input()
def check_alnum(string):
    return (any(c.isalnum() for c in string))

def check_alpha(string):
    return (any(c.isalpha() for c in string))

def check_digit(string):
    return (any(c.isdigit() for c in string))

def check_lower(string):
    return (any(c.islower() for c in string))

def check_upper(string):
    return (any(c.isupper() for c in string))

for check in (check_alnum, check_alpha, check_digit, check_lower, check_upper):
    print(check(s))

