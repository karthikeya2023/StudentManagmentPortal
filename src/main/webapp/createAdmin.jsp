<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Admin</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #f6f9ff, #eaf0ff);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.card {
    background: white;
    width: 380px;
    padding: 35px;
    border-radius: 16px;
    box-shadow: 0 25px 45px rgba(0,0,0,0.08);
}

h2 {
    text-align: center;
    color: #2c3e50;
    margin-bottom: 25px;
}

input {
    width: 100%;
    padding: 12px;
    margin-bottom: 16px;
    border-radius: 8px;
    border: 1px solid #dce3ea;
}

button {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 8px;
    background: linear-gradient(135deg, #5a8dee, #3f6ad8);
    color: white;
    font-size: 15px;
    cursor: pointer;
}

.success {
    color: #27ae60;
    text-align: center;
    margin-top: 10px;
}

.error {
    color: #e74c3c;
    text-align: center;
    margin-top: 10px;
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

</style>
</head>

<body>

<div class="card">
    <h2>Create Admin</h2>

    <form action="createAdmin" method="post">
     	<input type="number" name="Id" placeholder="Admin Id" required>
        <input type="email" name="email" placeholder="Admin Email" required>
        <input type="password" name="password" placeholder="Password" required>

        <button type="submit">Create Admin</button>
    </form>

    <% if (request.getParameter("success") != null) { %>
        <div class="success">Admin Created Successfully</div>
    <% } %>
    <div class="footer">
        <a href="AdminDashBoard.jsp">⬅ Back to Dashboard</a>
    </div>

    <% if (request.getParameter("error") != null) { %>
        <div class="error">Admin Already Exists</div>
    <% } %>
</div>

</body>
</html>
