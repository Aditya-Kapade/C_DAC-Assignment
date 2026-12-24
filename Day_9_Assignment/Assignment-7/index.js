
const mysql = require("mysql2/promise");
const dotenv = require("dotenv");

dotenv.config();

const db = mysql.createPool({
    host: process.env.DB_HOST,
    port: Number(process.env.DB_PORT),
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_DATABASE,
    connectionLimit: 10,
    waitForConnections: true
});

async function getAllUsers() {
    const [rows] = await db.execute("SELECT * FROM users");
    console.log(rows);
}

async function getUserById(id) {
    const [rows] = await db.execute(
        "SELECT * FROM users WHERE user_id = ?", [id]
    );
    console.log(rows);
}

async function getUserByEmail(email) {
    const [rows] = await db.execute(
        "SELECT * FROM users WHERE email = ?", [email]
    );
    console.log(rows);
}

async function createUser(name, email, password, phone, designation, role) {
    const [result] = await db.execute(
        `INSERT INTO users
        (name, email, password, phone, designation, role)
        VALUES (?, ?, ?, ?, ?, ?)`,
        [name, email, password, phone, designation, role]
    );
    console.log("Inserted User ID:", result.insertId);
}

async function updateUser(user_id, name, phone, designation) {
    const [result] = await db.execute(
        `UPDATE users
        SET name = ?, phone = ?, designation = ?
        WHERE user_id = ?`,
        [name, phone, designation, user_id]
    );
    console.log("Updated rows:", result.affectedRows);
}

async function updateUsersStatus(user_id, status) {
    const [result] = await db.execute(
        "UPDATE users SET status = ? WHERE user_id = ?",
        [status, user_id]
    );
    console.log("Updated rows:", result.affectedRows);
}

async function deleteUser(user_id) {
    const [result] = await db.execute(
        "DELETE FROM users WHERE user_id = ?", [user_id]
    );
    console.log("Deleted rows:", result.affectedRows);
}


async function getAllCourses() {
    const [rows] = await db.execute("SELECT * FROM courses");
    console.log(rows);
}

async function getCourseById(id) {
    const [rows] = await db.execute(
        "SELECT * FROM courses WHERE course_id = ?", [id]
    );
    console.log(rows);
}

async function createCourse(
    courseName, description, startDate, endDate, totalPlannedHours
) {
    const [result] = await db.execute(
        `INSERT INTO courses
        (course_name, description, start_date, end_date, total_planned_hours)
        VALUES (?, ?, ?, ?, ?)`,
        [courseName, description, startDate, endDate, totalPlannedHours]
    );
    console.log("Inserted Course ID:", result.insertId);
}

async function updateCourse(
    courseId, courseName, description, startDate, endDate, totalPlannedHours
) {
    const [result] = await db.execute(
        `UPDATE courses
        SET course_name = ?, description = ?, start_date = ?,
        end_date = ?, total_planned_hours = ?
        WHERE course_id = ?`,
        [courseName, description, startDate, endDate, totalPlannedHours, courseId]
    );
    console.log("Updated rows:", result.affectedRows);
}

async function updateStatus(courseId, status) {
    const [result] = await db.execute(
        "UPDATE courses SET status = ? WHERE course_id = ?",
        [status, courseId]
    );
    console.log("Updated rows:", result.affectedRows);
}

async function deleteCourse(courseId) {
    const [result] = await db.execute(
        "DELETE FROM courses WHERE course_id = ?", [courseId]
    );
    console.log("Deleted rows:", result.affectedRows);
}

async function getCoursesByStatus(status) {
    const [rows] = await db.execute(
        "SELECT * FROM courses WHERE status = ?", [status]
    );
    console.log(rows);
}


async function getAllModules() {
    const [rows] = await db.execute("SELECT * FROM modules");
    return rows;
}

async function getModuleById(moduleId) {
    const [rows] = await db.execute(
        "SELECT * FROM modules WHERE module_id = ?", [moduleId]
    );
    return rows[0] || null;
}

async function getModulesByCourse(courseId) {
    const [rows] = await db.execute(
        "SELECT * FROM modules WHERE course_id = ?", [courseId]
    );
    return rows;
}

async function createModule(courseId, moduleName, description, plannedHours) {
    const [result] = await db.execute(
        `INSERT INTO modules
        (course_id, module_name, description, planned_hours)
        VALUES (?, ?, ?, ?)`,
        [courseId, moduleName, description, plannedHours]
    );
    return result.insertId;
}

async function updateModule(moduleId, moduleName, description, plannedHours) {
    const [result] = await db.execute(
        `UPDATE modules
        SET module_name = ?, description = ?, planned_hours = ?
        WHERE module_id = ?`,
        [moduleName, description, plannedHours, moduleId]
    );
    return result.affectedRows;
}

async function updateModuleStatus(moduleId, status) {
    const [result] = await db.execute(
        "UPDATE modules SET status = ? WHERE module_id = ?",
        [status, moduleId]
    );
    return result.affectedRows;
}

async function deleteModule(moduleId) {
    const [result] = await db.execute(
        "DELETE FROM modules WHERE module_id = ?", [moduleId]
    );
    return result.affectedRows;
}



async function testModules() {
    try {
        console.log("All Modules:", await getAllModules());

        console.log("Module 1:", await getModuleById(1));

        console.log("Course 1 Modules:", await getModulesByCourse(1));

        const newId = await createModule(
            1,
            "Core Java",
            "OOP, Collections, Streams, and Multithreading",
            120
        );

        console.log("Inserted Module ID:", newId);

        console.log(
            "Updated rows:",
            await updateModule(
                newId,
                "Core and Advanced Java",
                "OOP, Streams, JDBC",
                130
            )
        );

        console.log(
            "Status updated rows:",
            await updateModuleStatus(newId, "ONGOING")
        );

        console.log("Deleted rows:", await deleteModule(newId));

    } catch (err) {
        console.error("Error:", err.message);
    } finally {
        await db.end();
    }
}




async function main() {
    try {
        console.log("===== COURSE DELETE TEST =====");

        await deleteCourse(2);

        console.log("Checking courses after deletion:");

        await getAllCourses();

    } catch (err) {
        console.error("Database Error:", err.message);
    } finally {
        await db.end();
    }
}

main();