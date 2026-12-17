#Calculate the letter grade based on a numeric score. 
# A: 90-100, 
# B: 80-89, 
# C: 70-79, 
# D: 60-69, 
# F: below 60.


num = int(input("Enter the num\n")) 
if num>=90 and num<=100:
    print("A")
elif num>=80 and num<=90:
    print("B")
elif num>=70 and num<=80:
    print("C")
elif num>=60 and num<=69:
    print("D")
else:
    print("F")