<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile</title>

<style>
    /* === Background & Animation === */
    body {
        margin: 0;
        font-family: 'Poppins', sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(120deg, #4e73df, #1cc88a, #36b9cc);
        background-size: 300% 300%;
        animation: gradientMove 6s infinite alternate;
    }

    @keyframes gradientMove {
        0% { background-position: left; }
        100% { background-position: right; }
    }

    /* === Profile Card === */
    .profile-card {
        background: #fff;
        border-radius: 20px;
        width: 450px;
        padding: 30px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.3);
        text-align: center;
        position: relative;
        overflow: hidden;
        animation: fadeInUp 1s ease-in-out;
    }

    @keyframes fadeInUp {
        from { transform: translateY(40px); opacity: 0; }
        to { transform: translateY(0); opacity: 1; }
    }

    /* === Decorative Graphics (Bubbles) === */
    .bubble {
        position: absolute;
        border-radius: 50%;
        background: rgba(78,115,223,0.2);
        animation: float 6s infinite ease-in-out;
        z-index: 0;
    }

    .bubble:nth-child(1) {
        width: 80px; height: 80px; top: -30px; left: -30px; animation-delay: 0s;
    }
    .bubble:nth-child(2) {
        width: 100px; height: 100px; bottom: -40px; right: -40px; animation-delay: 2s;
    }

    @keyframes float {
        0%, 100% { transform: translateY(0px); }
        50% { transform: translateY(-15px); }
    }

    /* === Profile Content === */
    .avatar {
        width: 100px;
        height: 100px;
        border-radius: 50%;
        margin-bottom: 15px;
        object-fit: cover;
        border: 3px solid #4e73df;
        animation: glow 2s infinite alternate;
    }

    @keyframes glow {
        from { box-shadow: 0 0 10px rgba(78,115,223,0.6); }
        to { box-shadow: 0 0 20px rgba(28,200,138,0.8); }
    }

    h2 {
        color: #4e73df;
        margin-bottom: 10px;
        font-size: 24px;
        font-weight: bold;
    }

    p {
        color: #333;
        font-size: 15px;
        margin: 6px 0;
    }

    .info-box {
        background: #f8f9fc;
        padding: 15px;
        border-radius: 10px;
        margin-top: 15px;
    }

    /* === Buttons === */
    .btn {
        display: inline-block;
        margin: 10px;
        padding: 12px 25px;
        border-radius: 8px;
        font-weight: bold;
        text-decoration: none;
        color: #fff;
        background: #4e73df;
        transition: 0.3s;
    }

    .btn:hover {
        transform: scale(1.05);
        background: #2e59d9;
    }

    .logout {
        background: #e74a3b;
    }

    .logout:hover {
        background: #c0392b;
    }

</style>
</head>

<body>

<div class="profile-card">
    <div class="bubble"></div>
    <div class="bubble"></div>

    <!-- Optional static avatar graphic -->
    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="User Avatar" class="avatar">

    <%
        UserBean ub = (UserBean)application.getAttribute("UserBean");
        String fn = (String)request.getAttribute("fname");
        out.println("<h2>Welcome, " + fn + " 👋</h2>");
        
        String pwd = ub.getU_pwd();
        String confidentialpwd = pwd.substring(0,1) + "*****" + pwd.substring(pwd.length()-1);

        out.println("<div class='info-box'>");
        out.println("<p><b>Username:</b> " + ub.getU_name() + "</p>");
        out.println("<p><b>Password:</b> " + confidentialpwd + "</p>");
        out.println("<p><b>First Name:</b> " + ub.getU_fname() + "</p>");
        out.println("<p><b>Last Name:</b> " + ub.getU_lname() + "</p>");
        out.println("<p><b>Email:</b> " + ub.getU_mail() + "</p>");
        out.println("<p><b>Phone:</b> " + ub.getU_phone() + "</p>");
        out.println("</div>");
    %>

    <a href="edit" class="btn">✏️ Edit Profile</a>
    <a href="logout" class="btn logout">🚪 Logout</a>
</div>

</body>
</html>
