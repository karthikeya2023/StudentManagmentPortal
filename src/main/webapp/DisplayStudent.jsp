<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #f6f9ff, #eaf0ff);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.card {
    background: white;
    width: 420px;
    border-radius: 18px;
    box-shadow: 0 30px 50px rgba(0,0,0,0.08);
    overflow: hidden;
    animation: fadeIn 0.6s ease;
}

.header {
    background: linear-gradient(135deg, #5a8dee, #3f6ad8);
    color: white;
    padding: 20px;
    text-align: center;
}

.header h2 {
    margin: 0;
    font-weight: 600;
}

.content {
    padding: 25px;
}

.row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 14px;
    font-size: 14px;
}

.label {
    color: #7f8c8d;
    font-weight: 500;
}
input {
    width: 70%;
    padding: 12px;
    margin-bottom: 16px;
    border-radius: 8px;
    border: 1px solid #dce3ea;
}
button {
    width: 70%;
    padding: 12px;
    border: none;
    border-radius: 8px;
    background: linear-gradient(135deg, #5a8dee, #3f6ad8);
    color: white;
    font-size: 15px;
    cursor: pointer;
}
.value {
    color: #2c3e50;
    font-weight: 600;
}

.footer {
    text-align: center;
    padding: 15px;
    background: #f7f9fc;
}

.footer a {
    text-decoration: none;
    color: #3f6ad8;
    font-weight: 600;
}

.error {
    color: #e74c3c;
    text-align: center;
    font-weight: 600;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}
</style>

</head>
<body>

<%
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <div class="card">
        <div class="header">
            <h2>Error</h2>
        </div>
        <div class="content error">
            <%= msg %>
        </div>
    </div>
<%
    } else {
%>

<div class="card">
    <div class="header">
        <h2>Student ID Card</h2>
      <form action="DisplayById" method="post">
        <input type="number" name="studentId"
               placeholder="Enter Student ID" required>
        <button type="submit">View Student</button>
    </form>
    </div>

    <div class="content">
        <div class="row">
            <span class="label">Student ID</span>
            <span class="value"><%= request.getAttribute("id") %></span>
        </div>

        <div class="row">
            <span class="label">Name</span>
            <span class="value"><%= request.getAttribute("name") %></span>
        </div>

        <div class="row">
            <span class="label">Father Name</span>
            <span class="value"><%= request.getAttribute("father") %></span>
        </div>

        <div class="row">
            <span class="label">Mother Name</span>
            <span class="value"><%= request.getAttribute("mother") %></span>
        </div>

        <div class="row">
            <span class="label">Email</span>
            <span class="value"><%= request.getAttribute("email") %></span>
        </div>

        <div class="row">
            <span class="label">Course</span>
            <span class="value"><%= request.getAttribute("course") %></span>
        </div>
    </div>

    <div class="footer">
        <a href="AdminDashBoard.jsp">⬅ Back to Dashboard</a>
    </div>
</div>

<% } %>

</body>
</html>
