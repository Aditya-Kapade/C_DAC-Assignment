const mysql = require("mysql2/promise");
const dotenv = require("dotenv");
dotenv.config();

const db = mysql.createPool({
  host: process.env.DB_HOST,
  port: process.env.DB_PORT,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_DATABASE,
  connectionLimit: 10,
  waitForConnections: true,
});

// 1.User table

async function getAllUsers() {
  try {
    const [rows, cols] = await db.execute("SELECT * FROM users");
    console.log(rows);
    await db.end();
  } catch (err) {
    console.log(err);
  }
}

async function getUserById(id) {
  try {
    const [rows, cols] = await db.execute(
      "SELECT * FROM users WHERE user_id = ?",
      [id],
    );
    console.log(rows);
  } catch (err) {
    console.log(err);
  }
}

async function getUserByEmail(email) {
  try {
    const [rows, cols] = await db.execute(
      "SELECT * FROM users WHERE email = ?",
      [email],
    );
    console.log(rows);
  } catch (err) {
    console.log(err);
  }
}

async function createUser(name, email, password, phone, designation, role) {
  try {
    const [result] = await db.execute(
      "INSERT INTO users (name,email,password,phone,designation,role) VALUES(?,?,?,?,?,?)",
      [name, email, password, phone, designation, role],
    );
    console.log(result.affectedRows);
  } catch (err) {
    console.log(err);
  }
}

async function updateUser(user_id, name, phone, designation) {
  try {
    const [result] = await db.execute(
      "UPDATE users SET name = ?, phone = ?, designation = ? WHERE user_id = ?",
      [name, phone, designation, user_id],
    );

    console.log("Updated rows:", result.affectedRows);
  } catch (err) {
    console.log(err);
  }
}

async function updateUsersStatus(user_id, status) {
  try {
    const [result] = await db.execute(
      "UPDATE users SET status=? WHERE user_id = ?",
      [status, user_id],
    );
    await db.end();

    console.log("Updated rows:", result.affectedRows);
  } catch (err) {
    console.log(err);
  }
}

async function deleteUser(user_id) {
  try {
    const [result] = await db.execute("DELETE FROM users WHERE user_id = ?", [
      user_id,
    ]);
    await db.end();

    console.log("Updated rows:", result.affectedRows);
  } catch (err) {
    console.log(err);
  }
}

// - > User.
// getAllUsers();
// getUserById(2);
// getUserByEmail("priya.admin@example.com");

// createUser(
//     "Rohan Verma",
//     "rohan.staff@example.com",
//     "hashed_password_123",
//     "9876543215",
//     "Software Trainer",
//     "STAFF"
// );

// updateUser(3, "Amit K. Kulkarni", "9876549999", "Lead Technical Trainer");

// updateUsersStatus(5, "ACTIVE");
// deleteUser(2);


// Courses Management 

    async function getAllCourses(){
    try{
    const [rows,cols] = await db.execute("SELECT * FROM courses");
    console.log(rows);

    }catch(err){
        console.log(err); 
        
    }
}

// getAllCourses();

 async function getCourseById(id){
    try{
    const [rows,cols] = await db.execute("SELECT * FROM courses WHERE course_id = ?",[id]);
    console.log(rows);

    }catch(err){
        console.log(err); 
        
    }
}

// getCourseById(1)

 async function createCourse(courseName ,description , startDate ,endDate ,totalPlannedHours){
    try{
    const [result] = await db.execute("INSERT INTO courses (course_name ,description , start_date ,end_date ,total_planned_hours) VALUES(?,?,?,?,?)",[courseName ,description , startDate ,endDate ,totalPlannedHours]);
    console.log(result.affectedRows);

    }catch(err){
        console.log(err);    
    }
}

// createCourse(
//     "PG-DITISS Cyber Security",
//     "Network security, ethical hacking, and Linux administration",
//     "2027-02-01",
//     "2027-07-31",
//     850.00
// );



async function updateCourse(courseId,courseName ,description , startDate ,endDate ,totalPlannedHours){
    try{
    const [result] = await db.execute("UPDATE courses SET course_name=?,description=?,start_date=?, end_date=?,total_planned_hours=? WHERE course_id =?",[courseName ,description , startDate ,endDate ,totalPlannedHours,courseId]);
    console.log(result.affectedRows);

    }catch(err){
        console.log(err);    
    }
}

// updateCourse(
//     1,
//     "PG-DAC Full Stack Web Development",
//     "Updated curriculum covering React, Node.js, Spring Boot, and MySQL",
//     "2026-09-01",
//     "2027-03-15",
//     920.00
// );

async function updateStatus(courseId,status){
    try{
    const [result] = await db.execute("UPDATE courses SET status=? WHERE course_id =?",[status,courseId]);
    console.log(result.affectedRows);

    }catch(err){
        console.log(err);    
    }
    await db.end()
}

// updateStatus(1,"COMPLETED");


async function deleteCourse(courseId) {
    try {
        const sql = "DELETE FROM courses WHERE course_id = ?";
        const [result] = await db.execute(sql, [courseId]);
        return result.affectedRows;
    } catch (err) {
        console.error("Error deleting course:", err.message);
        throw err;
    }
}

// Calling statement
// const deletedCount = await deleteCourse(5);
// console.log("Affected rows:", deletedCount);

async function getCoursesByStatus(status) {
    try {
        const sql = "SELECT * FROM courses WHERE status = ?";
        const [rows] = await db.execute(sql, [status]);
        return rows;
    } catch (err) {
        console.error("Error fetching courses by status:", err.message);
        throw err;
    }
}

// Calling statement
// const ongoingCourses = await getCoursesByStatus("ONGOING");
// console.log("Matching courses:", ongoingCourses);


async function getAllModules() {
    const sql = "SELECT * FROM modules";
    const [rows] = await db.execute(sql);
    return rows;
}

async function getModuleById(moduleId) {
    const sql = "SELECT * FROM modules WHERE module_id = ?";
    const [rows] = await db.execute(sql, [moduleId]);
    return rows[0] || null;
}

async function getModulesByCourse(courseId) {
    const sql = "SELECT * FROM modules WHERE course_id = ?";
    const [rows] = await db.execute(sql, [courseId]);
    return rows;
}

async function createModule(courseId, moduleName, description, plannedHours) {
    const sql = `
        INSERT INTO modules (course_id, module_name, description, planned_hours) 
        VALUES (?, ?, ?, ?)
    `;
    const [result] = await db.execute(sql, [courseId, moduleName, description, plannedHours]);
    return result.insertId;
}

async function updateModule(moduleId, moduleName, description, plannedHours) {
    const sql = `
        UPDATE modules 
        SET module_name = ?, description = ?, planned_hours = ? 
        WHERE module_id = ?
    `;
    const [result] = await db.execute(sql, [moduleName, description, plannedHours, moduleId]);
    return result.affectedRows;
}

async function updateModuleStatus(moduleId, status) {
    const sql = "UPDATE modules SET status = ? WHERE module_id = ?";
    const [result] = await db.execute(sql, [status, moduleId]);
    return result.affectedRows;
}

async function deleteModule(moduleId) {
    const sql = "DELETE FROM modules WHERE module_id = ?";
    const [result] = await db.execute(sql, [moduleId]);
    return result.affectedRows;
}

async function testModules() {
    try {
        console.log("All Modules:", await getAllModules());
        console.log("Module 1:", await getModuleById(1));
        console.log("Course 1 Modules:", await getModulesByCourse(1));

        const newId = await createModule(1, "Core Java", "OOP, Collections, Streams, and Multithreading", 120.00);
        console.log("Inserted Module ID:", newId);

        console.log("Updated rows:", await updateModule(newId, "Core & Advanced Java", "OOP, Streams, JDBC", 130.00));
        console.log("Status updated rows:", await updateModuleStatus(newId, "ONGOING"));
        console.log("Deleted rows:", await deleteModule(newId));
    } catch (err) {
        console.error("Error:", err.message);
    }
}

testModules();


