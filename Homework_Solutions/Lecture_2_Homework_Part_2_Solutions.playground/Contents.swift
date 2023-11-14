
/*
 Problem Statement:
 We will be practicing using collections, constants and variables, operators, optionals, and data types by going through a series of short questions surrounding a virtual classroom
 */


// Instructions: go through the following 6 mini problems, adding code after the blocks that read // Your code here:


// 1. Define variables or constants for the first name, middle name, last name, and highest test score of the year so far for a sample student. Please assign values for these items.

// Your code here:
let firstName = "Alex"
let middleName = "James"
let lastName = "Rickman"
var highestScoreSoFar = 93.0


// 2. The student was able to get some extra credit! This allows them to increase their score value from part 1. by 20 percent! Please create a new variable storing the updated score, using the old variable to directly calculate the new score. Ex. if I have var score = 10, a 30 % increase would 1.3 * score.

// Your code here:
highestScoreSoFar *= 1.2



// 3. Below is a set of class pet types allowed by the School Board. Please add one more type to the set.
var allowedClassPets: Set<String> = ["Hamster", "Guinea Pig", "Frog", "Snake"]

// Your code here:
allowedClassPets.update(with: "Fish")
