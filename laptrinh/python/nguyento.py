import math

def la_so_nguyen_to(n):
    if n < 2:
        return False
    for i in range(2, int(math.isqrt(n)) + 1):
        if n % i == 0:
            return False
    return True

def main():
    try:
        n = int(input("Nhap vao mot so nguyen N: "))
        if la_so_nguyen_to(n):
            print(f"{n} la so nguyen to.")
        else:
            print(f"{n} khong phai la so nguyen to.")
    except ValueError:
        print("Vui long nhap mot so nguyen hop le.")

if __name__ == "__main__":
    main()
