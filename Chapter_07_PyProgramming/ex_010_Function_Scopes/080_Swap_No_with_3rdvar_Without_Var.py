# With 3rd variable
a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
temp = a
a = b
b = temp
print("After swapping: a =", a, "b =", b)

# Without 3rd variable
c = int(input("Enter first number: "))
d = int(input("Enter second number: "))
c = c + d
d = c - d
c = c - d
print("After swapping: c =", c, "d =", d)