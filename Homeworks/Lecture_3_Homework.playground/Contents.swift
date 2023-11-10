//Lecture 3 Content: conditionals, loops, functions, collections, tuples


// 4. Below are 3 students packaged into tuples with their name and test score. Create an array or Ints containing just the scores in descending order.
let studentOne = (name: "Alex", score: 10)
let studentTwo = (name: "Navdeep", score: 15)
let studentThree = (name: "Christina", score: 20)


// Your code here:
let students = [studentThree, studentTwo, studentOne]

// 5. Based on the scores from part 4., the students have been awarded grades. Alex received a C, Navdeep a B, and Christina an A. Create a dictionary storing Key-Values pairs of this data, with the key being the name and the value being the grade. Note: the grade must be of type Character for full credit.

// Your code here:
var grades = ["Alex": "C", "Navdeep": "B", "Christina": "A"]
print(type(of: grades))
// 6. Navdeep got some extra credit! The teacher bumped up his grade in the class from a B to an A. Without creating another dictionary, edit the dictionary from part 5 to replace Navdeep's grade of B with an A

// Your code here:
grades["Navdeep"] = "A"
print(grades)



//Lecture 4 Content: enumerations, structs, tuples, closures


// This assignment will take us through a hypothetical class arrangement, going through the core concepts of Control-Flow, Loops, and Functions.




/* 1. Write a function that accepts the following parameters:
1) a tuple of (String, Int) pairs representing a student name and their test score
2) a threshold score that is needed to pass
 
 Write the body of the function to return either "Pass" or "Fail" depending on whether the score is above the inputted threshold
 
 
 Create 3 test inputs and call your function with them.
 */


// Your Code Below:
func passorfail(name:String, score: Int) {
    if score >= 50 {
        print("Passing")
    } else {
        print("Failure")
    }
}

passorfail(name: "john", score: 50)
passorfail(name: "timmy", score: 90)
passorfail(name: "minny", score: 40)
/*
 2. Write a function that accepts an array of Tuples of (String, Int) pairs representing a Name and Test Score of a student, as well as a score threshold, and returns an array of Strings representing the names of the students who passed.
 
 Create 3 test inputs and call your function with them.
 */

// Your Code Below:


func passers(studentsScore: [(name: String, score: Int)], threshold: Int) -> [String] {
    var passed: [String] = []
    for student in studentsScore {
        if student.score > threshold {
            passed.append(student.name)
        }
    }
    return passed
}

let scores1 = [("Timmy", 90),("Jeremy", 60),("Sydney", 85)]
let threshold1 = 70

/*
 
 3. Write a function that accepts an array of Tuples of (String, Int) pairs representing a Name and Test Score of a student, as well as a score threshold. In the body of the function, write code to filter out tuple values of the input array where the scores were below the given input threshold. Return the filtered array.
 
    Hint: use the built-in Array filter method.
 
 Create 3 test inputs and call your function with them.
 */


// Your Code Below:
func passing(studentScores: [(name: String, score: Int)], threshold: Int) -> [(String, Int)] {
    var passing = studentScores
    passing.filter { (name: String, score: Int) in
        score > threshold
        }
    return passing
}

// ? let studentScores = [(name: String, score: Int)]


