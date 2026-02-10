<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Signup</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #f4f8fb, #e8f1ff);
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
}

.card {
    background: #ffffff;
    width: 420px;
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
    margin-bottom: 22px;
}

.input-group {
    margin-bottom: 14px;
}

input, select {
    width: 100%;
    padding: 11px;
    border-radius: 8px;
    border: 1px solid #dce3ea;
    outline: none;
    font-size: 14px;
}

input:focus, select:focus {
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
    margin-top: 10px;
    transition: transform 0.2s, box-shadow 0.2s;
}

button:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 20px rgba(75,123,236,0.3);
}

.footer {
    text-align: center;
    margin-top: 16px;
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
    <h2>Student Registration</h2>

    <form action="SignUp" method="post">
        <div class="input-group">
            <input type="text" name="studentId" placeholder="Student ID" required>
        </div>

        <div class="input-group">
            <input type="text" name="studentName" placeholder="Student Name" required>
        </div>

        <div class="input-group">
            <input type="text" name="fatherName" placeholder="Father Name" required>
        </div>

        <div class="input-group">
            <input type="text" name="motherName" placeholder="Mother Name" required>
        </div>

        <div class="input-group">
            <input type="email" name="email" placeholder="Email Address" required>
        </div>

        <div class="input-group">
            <select name="course" required>
                <option value="">Select Course</option>
                <option>B.Tech</option>
                <option>B.Sc</option>
                <option>BCA</option>
                <option>MCA</option>
                <option>MBA</option>
            </select>
        </div>

        <button type="submit">Create Account</button>
    </form>
    <div class="footer">
        Already have an account? <a href="login.jsp">Login</a>
    </div>
    
</div>

</body>
</html>
