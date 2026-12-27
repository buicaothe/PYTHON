def split_and_join(line):
    line = line.split(" ")
    line = "-".join(line)
    return line


str = input()
result = split_and_join(str)
print(result)