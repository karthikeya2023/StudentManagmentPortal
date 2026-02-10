<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #f7f9fc, #eaf1ff);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.card {
    background: white;
    width: 360px;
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
    margin-bottom: 18px;
    border-radius: 8px;
    border: 1px solid #dce3ea;
    font-size: 14px;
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

.error {
    color: #e74c3c;
    text-align: center;
    margin-top: 10px;
}
</style>
</head>

<body>

<div class="card">
    <h2>Admin Login</h2>

    <form action="AdminLogin" method="post">
        <input type="email" name="email" placeholder="Admin Email" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>

    <% 
    String error = (String) request.getAttribute("errorMsg");
    if (error != null) {
%>
    <div class="error"><%= error %></div>
<% } %>
</div>

</body>
</html>
