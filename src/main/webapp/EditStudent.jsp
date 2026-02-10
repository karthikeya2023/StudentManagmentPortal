<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Login</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #f4f8fb, #e8f1ff);
    height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
}

.card {
    background: #ffffff;
    width: 360px;
    padding: 35px;
    border-radius: 14px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.08);
    animation: slideFade 0.8s ease;
}

@keyframes slideFade {
    from {
        opacity: 0;
        transform: translateY(25px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

h2 {
    text-align: center;
    color: #2c3e50;
    margin-bottom: 25px;
}

.input-group {
    margin-bottom: 18px;
}

input {
    width: 100%;
    padding: 12px;
    border-radius: 8px;
    border: 1px solid #dce3ea;
    outline: none;
    font-size: 14px;
}

input:focus {
    border-color: #6ca0ff;
    box-shadow: 0 0 0 2px rgba(108,160,255,0.2);
}

button {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #6ca0ff, #4b7bec);
    border: none;
    border-radius: 8px;
    color: white;
    font-size: 15px;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
}

button:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 20px rgba(75,123,236,0.3);
}

.footer {
    text-align: center;
    margin-top: 18px;
    font-size: 14px;
}

.footer a {
    color: #4b7bec;
    text-decoration: none;
    font-weight: 500;
}
</style>
</head>

<body>

<div class="card">
    <h2>Edit Student Name</h2>

    <form action="EditStudentName" method="post">
        <div class="input-group">
            <input type="number" name="SId" placeholder="Enter Student Id" required>
        </div>

        <div class="input-group">
            <input type="text" name="UpdatedName" placeholder="Enter the Upated Student Name " required>
        </div>

        <button type="submit">Update Details</button>
    </form>
    <% if (request.getParameter("success") != null) { %>
        <div class="success">Student Name Updated Successfully</div>
    <% } %>
    <div class="footer">
        <a href="AdminDashBoard.jsp">⬅ Back to Dashboard</a>
    </div>
	<% 
    String error = (String) request.getAttribute("errorMsg");
    if (error != null) {
%>
    <div class="error"><%= error %></div>
<% } %>
    <div class="footer">
        Don’t have an account? <a href="SignUp.jsp">Sign up</a>
    </div>
</div>

</body>
</html>
