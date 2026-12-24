n = int(input())          # Đọc số lượng lệnh n từ dòng đầu tiên
lst = []                  # Khởi tạo danh sách rỗng

for _ in range(n):        # Lặp n lần để đọc và xử lý từng lệnh
    parts = input().split()   # Tách dòng lệnh thành danh sách các từ, vd: "insert 1 3" -> ["insert", "1", "3"]
    cmd = parts[0]            # Tên lệnh nằm ở phần tử đầu tiên

    if cmd == "insert":
        lst.insert(int(parts[1]), int(parts[2]))   # Chèn e (parts[2]) vào vị trí i (parts[1])
    elif cmd == "print":
        print(lst)                                 # In danh sách dưới dạng [a, b, c]
    elif cmd == "remove":
        lst.remove(int(parts[1]))                  # Xóa lần xuất hiện đầu tiên của e
    elif cmd == "append":
        lst.append(int(parts[1]))                  # Thêm e vào cuối danh sách
    elif cmd == "sort":
        lst.sort()                                 # Sắp xếp tại chỗ (in-place)
    elif cmd == "pop":
        lst.pop()                                  # Xóa phần tử cuối
    elif cmd == "reverse":
        lst.reverse()                              # Đảo ngược danh sách tại chỗ
