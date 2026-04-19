class TestRunner:
    def __init__(self):
        self.tests = []

    def add_test(self, test):
        self.tests.append(test)

    def run_tests(self):
        for test in self.tests:
            test.run()

class Test:
    def __init__(self, name):
        self.name = name
        self.passed = False

    def run(self):
        print(f"Running test {self.name}")
        try:
            self.test_method()
            self.passed = True
        except Exception as e:
            print(f"Test {self.name} failed: {str(e)}")
        print(f"Test {self.name} {'passed' if self.passed else 'failed'}")

class Test1(Test):
    def test_method(self):
        assert 1 == 1

class Test2(Test):
    def test_method(self):
        assert 1 == 2

class Test3(Test):
    def test_method(self):
        assert 2 == 2

def main():
    runner = TestRunner()
    runner.add_test(Test1("Test1"))
    runner.add_test(Test2("Test2"))
    runner.add_test(Test3("Test3"))
    runner.run_tests()

if __name__ == "__main__":
    main()

class TestSuite:
    def __init__(self):
        self.tests = []

    def add_test(self, test):
        self.tests.append(test)

    def run(self):
        for test in self.tests:
            test.run()

class Test4(Test):
    def test_method(self):
        assert 3 == 3

class Test5(Test):
    def test_method(self):
        assert 4 == 4

class Test6(Test):
    def test_method(self):
        assert 5 == 5

def run_test_suite():
    suite = TestSuite()
    suite.add_test(Test4("Test4"))
    suite.add_test(Test5("Test5"))
    suite.add_test(Test6("Test6"))
    suite.run()

class Test7(Test):
    def test_method(self):
        assert 6 == 6

class Test8(Test):
    def test_method(self):
        assert 7 == 7

class Test9(Test):
    def test_method(self):
        assert 8 == 8

def run_test_suite2():
    suite = TestSuite()
    suite.add_test(Test7("Test7"))
    suite.add_test(Test8("Test8"))
    suite.add_test(Test9("Test9"))
    suite.run()