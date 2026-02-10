<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: #f4f7fc;
}
button {
    width: 70%;
    padding: 12px;
    border: none;
    border-radius: 8px;
    background: linear-gradient(135deg, #5a8dee, #3f6ad8);
    color: white;
    font-size: 12px;
    cursor: pointer;
}
.container {
    padding: 40px;
}

h1 {
    color: #2c3e50;
    margin-bottom: 30px;
}

.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 20px;
}

.card {
    background: white;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 15px 30px rgba(0,0,0,0.08);
    text-align: center;
    cursor: pointer;
    transition: transform 0.25s ease, box-shadow 0.25s ease;
}

.card:hover {
    transform: translateY(-6px);
    box-shadow: 0 25px 40px rgba(0,0,0,0.12);
}

.card h3 {
    color: #34495e;
    margin-bottom: 10px;
}
</style>
</head>

<body>

<div class="container">
    <h1>Admin Dashboard</h1>

    <div class="grid">
        <div class="card" onclick="location.href='SignUp.jsp'">
            <h3>Create Student</h3>
        </div>

        <div class="card" onclick="location.href='EditStudent.jsp'">
            <h3>Edit Student By Id</h3>
        </div>

        <div class="card" onclick="location.href='createAdmin.jsp'">
            <h3>Admin Creation</h3>
        </div>

        <div class="card" onclick="location.href='DisplayStudent.jsp'">
            <h3>Display Student By ID</h3>
        </div>

        <div class="card" onclick="location.href='DisplayAllStudents.jsp'">
        	<h3>Display All Student</h3>
            <form action="DisplayAllStudents" method="get">
    			<button type="submit">Display All Students</button>
			</form>
        </div>

        <div class="card" onclick="location.href='DeleteStudentId.jsp'">
            <h3>Delete Student By ID</h3>
        </div>
    </div>
</div>

</body>
</html>
    