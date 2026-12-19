user_input = int(input("Enter a number"))
if user_input % 2 == 0:
    print("even")
else:
    print("odd")


#Alternate way of doing this via the lamda
print((lambda user_input: "even" if user_input % 2 == 0 else "odd")(int(input("Enter a number: "))))