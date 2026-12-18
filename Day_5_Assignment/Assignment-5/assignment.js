
const students = [
    {
        id: 1,
        name: "Rahul Patil",
        email: "rahul@gmail.com",
        course: "MERN Stack",
        marks: 85,
        city: "Pune",
        isActive: true
    },
    {
        id: 2,
        name: "Priya Sharma",
        email: "priya@gmail.com",
        course: "Java",
        marks: 92,
        city: "Mumbai",
        isActive: true
    },
    {
        id: 3,
        name: "Amit Deshmukh",
        email: "amit@gmail.com",
        course: "Python",
        marks: 68,
        city: "Pune",
        isActive: false
    },
    {
        id: 4,
        name: "Sneha Joshi",
        email: "sneha@gmail.com",
        course: "MERN Stack",
        marks: 75,
        city: "Nashik",
        isActive: true
    },
    {
        id: 5,
        name: "Rohan Shinde",
        email: "rohan@gmail.com",
        course: "Java",
        marks: 55,
        city: "Mumbai",
        isActive: true
    },
    {
        id: 6,
        name: "Neha Pawar",
        email: "neha@gmail.com",
        course: "Python",
        marks: 88,
        city: "Pune",
        isActive: true
    }
];

// Q1. Display all student records //

console.log("All Student Records:");
console.log(students);

// Q2. Display name, email and course using map() //

console.log("Student Name, Email and Course:");

const studentDetails = students.map((s) => {
    return {
        name: s.name,
        email: s.email,
        course: s.course
    };
});

console.log(studentDetails);

// Q3. Display MERN Stack students using filter() //

console.log("MERN Stack Students:");

const mernStudents = students.filter((s) => {
    return s.course === "MERN Stack";
});

console.log(mernStudents);

// 5. Display students who scored more than 75 marks

console.log("Students Scoring More Than 75:");

const highMarks = students.filter((s) => {
    return s.marks > 75;
});

console.log(highMarks);

// 6. Find student whose ID is 3

console.log("Student With ID 3:");

const student = students.find((s) => {
    return s.id === 3;
});

console.log(student);

// 7. Sort students by marks in descending order

console.log("Students Sorted By Marks:");

const sortedStudents = [...students].sort((a, b) => {
    return b.marks - a.marks;
});

console.log(sortedStudents);

// 8. Display student names in uppercase

console.log("Student Names In Uppercase:");

const upperNames = students.map((s) => {
    return s.name.toUpperCase();
});

console.log(upperNames);
