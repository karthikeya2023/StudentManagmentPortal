<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Students</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #f6f9ff, #eaf0ff);
    padding: 40px;
}

h2 {
    text-align: center;
    color: #2c3e50;
    margin-bottom: 30px;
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
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 14px;
    overflow: hidden;
    box-shadow: 0 25px 45px rgba(0,0,0,0.08);
}

th {
    background: #5a8dee;
    color: white;
    padding: 14px;
    text-align: left;
    font-size: 14px;
}

td {
    padding: 14px;
    border-bottom: 1px solid #edf1f7;
    font-size: 14px;
    color: #34495e;
}

tr:hover {
    background: #f4f7ff;
}

.empty {
    text-align: center;
    color: #e74c3c;
    margin-top: 20px;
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
</style>
</head>

<body>

<h2>All Students Details</h2>


<%
    List<String[]> students =
        (List<String[]>) request.getAttribute("students");

    if (students == null || students.isEmpty()) {
%>
    <div class="empty">No Students Found</div>
<%
    } else {
%>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Father</th>
        <th>Mother</th>
        <th>Email</th>
        <th>Course</th>
    </tr>

    <% for (String[] s : students) { %>
    <tr>
        <td><%= s[0] %></td>
        <td><%= s[1] %></td>
        <td><%= s[2] %></td>
        <td><%= s[3] %></td>
        <td><%= s[4] %></td>
        <td><%= s[5] %></td>
    </tr>
    <% } %>
</table>

<% } %>
<div class="footer">
        <a href="AdminDashBoard.jsp">⬅ Back to Dashboard</a>
    </div>

</body>
</html>
