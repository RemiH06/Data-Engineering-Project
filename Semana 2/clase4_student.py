class Student:
    def __init__(self, id:int, name: str, age: int, career:str) -> None:
        self.id = id
        self.name = name
        self.age = age
        self.career = career

    def study(self) -> str:
        return f"My student{self.name} who is {self.age} years old is studying {self.career}"

    def __repr__(self):
        return "This is a class to create an student"
    
    def __str__(self):
        return "This is a class to create an student"
        
class InternIteso(Student):
    def __init__(self, id, name, age, career):
        super().__init__(id, name, age, career)

if __name__ == '__main__':
    student_mariana = Student(1, "Mariana", 23, "Medicine")
    student_jorge = Student(2, "Jorge", 23, "Chemistry")
    print(repr(Student))
    print(student_mariana.study())
    print(student_jorge.study())