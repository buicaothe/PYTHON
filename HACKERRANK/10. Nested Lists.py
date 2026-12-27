n=int(input())
records = []
for _ in range(n):
    name = input()
    score = float(input())
    records.append([name,score])


B = []
for i in range(len(records)):
    B.append(records[i][1])
B = sorted(B)
second_low = B[1]
student = []
for i in range(len(records)):
    if records[i][1] == second_low:
        student.append(records[i][0])
student=sorted(student)
for name in student:
    print(name)

n = int(input())
records = []
for _ in range(n):
    name = input()
    score = float(input())
    records.append([name, score])

scores = sorted(set(record[1] for record in records))
second_low = scores[1]

students = sorted(record[0] for record in records if record[1] == second_low)
for name in students:
    print(name)