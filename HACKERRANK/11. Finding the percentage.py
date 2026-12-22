n = int(input())
student_marks = {}
for _ in range(n):
    name, *line = input().split()
    scores = list(map(float, line))
    student_marks[name] = scores
query_name = input()

print(student_marks)
print(student_marks[query_name][0])
print(student_marks[query_name][1])
print(student_marks[query_name][2])

print(query_name)
average_score = (sum(student_marks[query_name])/3)
print(f"{average_score:.2f}")