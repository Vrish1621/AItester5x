num = int(input("Enter a number to calculate its factorial: "))

def factorial(n):
    if n == 0:
        return 1
    else:
        return n * factorial(n-1)

result = factorial(num)
print("The factorial of", num, "is", result)