def before_after_ui_test(func):
    def wrapper():
        print("Before the UI Test")
        func()
        print("After the UI Test")
    return wrapper



@before_after_ui_test
def test_ui():
    print(" ==>>>> This is my UI Test EXECUTATION")

test_ui()