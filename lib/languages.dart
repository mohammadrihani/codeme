class Question {
  final String question;
  final List<String> options;
  final int answer;
  const Question(this.question, this.options, this.answer);
}
class Language {
  final String name;
  final String material;
  final String sampleCode;
  final String image;
  final List<Question> quiz;

  const Language({
    required this.name,
    required this.material,
    required this.sampleCode,
    required this.image,
    required this.quiz,
  });
}

const List<Language> languages = [
  Language(
    name: 'Python',
    material: '''
What is Python?
Python is a high-level, beginner-friendly language. It is interpreted, so you run code directly without a separate compile step. It is used for scripting, web, data science and AI.

Program Structure
There is no main method required and no semicolons. Code runs from top to bottom, and indentation (not braces) defines blocks.

Variables and Types
Python is dynamically typed, so you don't declare a type.
- Basic types: int, float, str, bool
- Collections: list, tuple, dict, set
  age = 20
  name = "Sam"

Operators
- Math: + - * / // % **
- Compare: == != < > <= >=
- Logic: and, or, not

Control Flow
- if / elif / else for decisions
- for item in collection loops over items
- while loops until a condition is false
- range(1, 6) gives the numbers 1 to 5
  for i in range(1, 6):
      print(i)

Functions
Defined with def. Indentation marks the body.
  def add(a, b):
      return a + b

Lists and Dictionaries
  nums = [1, 2, 3]
  nums.append(4)
  person = {"name": "Sam", "age": 20}

Object-Oriented Programming
Classes are blueprints. __init__ sets up a new object, and self refers to the object itself.
  class Dog:
      def __init__(self, name):
          self.name = name

Exceptions
  try:
      risky()
  except Exception:
      print("error")

Output
print() writes to the console.
''',
    sampleCode: '''total = 0
for i in range(1, 6):
    total += i
print(total)''',
    image: 'assets/images/python.png',
    quiz: [
      Question('Which keyword defines a function in Python?',
          ['func', 'def', 'function', 'define'], 1),
      Question('What marks a block of code in Python?',
          ['Braces', 'Indentation', 'Semicolons', 'Parentheses'], 1),
      Question('Which type stores key and value pairs?',
          ['list', 'tuple', 'dict', 'set'], 2),
    ],
  ),
  Language(
    name: 'Java',
    material: '''
What is Java?
Java is a general-purpose, object-oriented language. You compile it once to bytecode, and the Java Virtual Machine (JVM) runs that bytecode on any device. This is why people say "write once, run anywhere".

Program Structure
Every Java program lives inside a class. Execution starts at the main method.
  public class Main {
    public static void main(String[] args) { ... }
  }

Variables and Types
Java is strongly typed, so you declare a type for every variable.
- Primitives: int, double, boolean, char, long
- Objects: String, arrays, and your own classes
  int age = 20;  String name = "Sam";

Operators
- Math: + - * / %
- Compare: == != < > <= >=
- Logic: && || !

Control Flow
- if / else if / else for decisions
- switch for many fixed choices
- for, while, do-while for loops
- break stops a loop, continue skips to the next round

Methods
A method is a reusable block of code with a return type.
  static int add(int a, int b) { return a + b; }

Object-Oriented Programming
- Class: a blueprint. Object: a thing made from it (new Dog()).
- Encapsulation: keep fields private, expose them with getters and setters.
- Inheritance: a class can extend another and reuse its code.
- Polymorphism: one method name can behave differently in different classes.
- Interface: a contract of methods a class promises to implement.

Collections
- ArrayList: a resizable list
- HashMap: key and value pairs
- HashSet: unique values only

Exceptions
Errors are handled with try, catch and finally.
  try { risky(); } catch (Exception e) { ... }

Output
System.out.println() prints a line to the console.
''',
    sampleCode: '''int sum = 0;
for (int i = 1; i <= 5; i++) {
  sum += i;
}
System.out.println(sum);''',
    image: 'assets/images/java.png',
    quiz: [
      Question('What does the JVM run?',
          ['Source code', 'Bytecode', 'HTML', 'Only C code'], 1),
      Question('Where does a Java program start?',
          ['The first line', 'The main method', 'The init method', 'The file name'], 1),
      Question('Which keyword lets a class reuse another class?',
          ['extends', 'import', 'static', 'final'], 0),
    ],
  ),
  Language(
    name: 'Dart',
    material: '''
What is Dart?
Dart is a modern, object-oriented language made by Google. It is the language behind Flutter, so it is what this app is written in. It compiles to fast native code for phones and to JavaScript for the web.

Program Structure
Every program starts at main. Statements end with a semicolon.
  void main() {
    print("Hello");
  }

Variables and Types
Dart is statically typed, but it can work out the type for you.
- Types: int, double, String, bool
- var lets Dart infer the type
- final is set once at run time. const is fixed at compile time.
  int age = 20;
  var name = "Sam";
  final city = "Beirut";

Null Safety
A type cannot be null unless you add a question mark.
  String? nickname;   (this one can be null)

String interpolation
Put a variable inside a string with a dollar sign. Keep the backslash in this example so the app shows the symbol.
  print("Hi \$name");

Operators
- Math: + - * / ~/ %
- Compare: == != < > <= >=
- Logic: && || !
- ?? gives a fallback value when something is null

Control Flow
- if / else if / else
- switch
- for, for-in, while, do-while
  for (int i = 1; i <= 5; i++) { print(i); }

Functions
  int add(int a, int b) { return a + b; }
  int add(int a, int b) => a + b;   (short form)
Named parameters use braces and can be marked required.

Collections
  List<int> nums = [1, 2, 3];
  Map<String, int> ages = {"Sam": 20};
  Set<String> tags = {"a", "b"};

Classes
  class Dog {
    final String name;
    Dog(this.name);
  }

ASYNC
Future represents a value that arrives later. async and await let you wait for it.

Exceptions
  try { risky(); } catch (e) { print(e); }
''',
    sampleCode: '''void main() {
  int sum = 0;
  for (int i = 1; i <= 5; i++) {
    sum += i;
  }
  print(sum);
}''',
    image: 'assets/images/dart.png',
    quiz: [
      Question('Which framework is Dart the language behind?',
          ['Django', 'Flutter', 'Spring', 'Rails'], 1),
      Question('How do you make a String able to be null?',
          ['String!', 'String?', 'null String', 'String*'], 1),
      Question('Which keyword is set once at run time?',
          ['var', 'final', 'int', 'static'], 1),
    ],
  ),
  Language(
    name: 'C',
    material: '''
What is C?
C is a fast, low-level, compiled language. It gives you direct control over memory and is used for operating systems, embedded devices and performance-critical software. Many languages, including Java, borrowed their syntax from C.

Program Structure
Programs start at main. Header files are included at the top with #include.
  #include <stdio.h>
  int main() {
    return 0;
  }

Variables and Types
C is statically typed. You declare a type, and every statement ends with a semicolon.
- int, float, double, char
- There is no built-in string type. A string is an array of char.
  int age = 20;
  char grade = 'A';

Operators
- Math: + - * / %
- Compare: == != < > <= >=
- Logic: && || !

Control Flow
- if / else if / else
- switch
- for, while, do-while
- break and continue

Functions
You write the return type, the name and the parameters.
  int add(int a, int b) { return a + b; }

Arrays
A fixed-size list of one type. The first index is 0.
  int nums[3] = {1, 2, 3};

Pointers
A pointer stores the memory address of another variable.
  int x = 5;
  int *p = &x;   (p holds the address of x)
  *p reads the value stored at that address.

Structs
A struct groups related variables into one type.
  struct Person { char name[20]; int age; };

Memory
You manage memory yourself.
- malloc() reserves memory
- free() gives it back
Forgetting to free memory causes a memory leak.

Output
printf() prints to the console. %d stands for an integer, %f for a float, %s for a string.
''',
    sampleCode: '''#include <stdio.h>
int main() {
  int sum = 0;
  for (int i = 1; i <= 5; i++) {
    sum += i;
  }
  printf("%d", sum);
  return 0;
}''',
    image: 'assets/images/c.png',
    quiz: [
      Question('How do you give memory back after malloc?',
          ['delete', 'free()', 'release()', 'close()'], 1),
      Question('What does a pointer store?',
          ['A copy of a value', 'A memory address', 'A string', 'A function name'], 1),
      Question('Which format code prints an integer in printf?',
          ['%s', '%f', '%d', '%c'], 2),
    ],
  ),
];