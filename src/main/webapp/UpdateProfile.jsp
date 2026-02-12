<%@page import="com.pack1.UserBean"%>
<%@page import="org.apache.catalina.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>

<style>
    /* === Animated Gradient Background === */
    body {
        margin: 0;
        font-family: 'Poppins', sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        overflow: hidden;
        background: linear-gradient(270deg, #1cc88a, #4e73df, #36b9cc, #6f42c1);
        background-size: 800% 800%;
        animation: gradientFlow 10s ease infinite;
    }

    @keyframes gradientFlow {
        0% {background-position: 0% 50%;}
        50% {background-position: 100% 50%;}
        100% {background-position: 0% 50%;}
    }

    /* === Floating Particles (Graphics) === */
    .particle {
        position: absolute;
        border-radius: 50%;
        background: rgba(255,255,255,0.2);
        animation: floaty 8s infinite ease-in-out;
    }

    @keyframes floaty {
        0%, 100% { transform: translateY(0) rotate(0deg); opacity: 0.8; }
        50% { transform: translateY(-20px) rotate(180deg); opacity: 1; }
    }

    .particle:nth-child(1){width:100px;height:100px;top:10%;left:5%;animation-delay:0s;}
    .particle:nth-child(2){width:80px;height:80px;bottom:10%;right:10%;animation-delay:2s;}
    .particle:nth-child(3){width:60px;height:60px;top:70%;left:15%;animation-delay:4s;}
    .particle:nth-child(4){width:120px;height:120px;bottom:15%;right:30%;animation-delay:1s;}

    /* === Centered Card === */
    .dashboard {
        position: relative;
        z-index: 5;
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(10px);
        border-radius: 25px;
        padding: 40px 50px;
        text-align: center;
        box-shadow: 0 8px 25px rgba(0,0,0,0.3);
        animation: slideUp 1s ease-out;
        width: 420px;
    }

    @keyframes slideUp {
        from {transform: translateY(60px); opacity: 0;}
        to {transform: translateY(0); opacity: 1;}
    }

    /* === Title and Messages === */
    h2 {
        font-size: 28px;
        color: #fff;
        text-shadow: 0 0 15px rgba(255,255,255,0.8);
        margin-bottom: 10px;
        animation: glow 2s infinite alternate;
    }

    @keyframes glow {
        from {text-shadow: 0 0 10px #4e73df;}
        to {text-shadow: 0 0 20px #1cc88a;}
    }

    p {
        color: #f8f9fc;
        font-size: 16px;
        margin: 10px 0 20px;
        line-height: 1.5;
    }

    /* === Buttons === */
    .btn {
        display: inline-block;
        background: linear-gradient(90deg, #4e73df, #1cc88a);
        color: #fff;
        text-decoration: none;
        padding: 12px 25px;
        border-radius: 10px;
        margin: 10px;
        font-weight: bold;
        transition: 0.4s ease;
        box-shadow: 0 4px 15px rgba(0,0,0,0.3);
    }

    .btn:hover {
        transform: scale(1.1);
        background: linear-gradient(90deg, #1cc88a, #4e73df);
        box-shadow: 0 6px 20px rgba(0,0,0,0.4);
    }

    .logout {
        background: linear-gradient(90deg, #e74a3b, #c0392b);
    }

    .logout:hover {
        background: linear-gradient(90deg, #c0392b, #e74a3b);
    }

    /* === Decorative ring animation === */
    .ring {
        position: absolute;
        border: 3px solid rgba(255,255,255,0.25);
        border-radius: 50%;
        width: 350px;
        height: 350px;
        animation: spin 10s linear infinite;
        z-index: 1;
    }

    @keyframes spin {
        0% {transform: rotate(0deg);}
        100% {transform: rotate(360deg);}
    }

</style>
</head>

<body>

<div class="particle"></div>
<div class="particle"></div>
<div class="particle"></div>
<div class="particle"></div>

<div class="ring"></div>

<div class="dashboard">
    <%
        String data = (String)request.getAttribute("msg");
        String fn = (String)request.getAttribute("fname");
        UserBean ub = (UserBean)application.getAttribute("UserBean");
    %>

    <h2>Welcome, <%= fn %> 🎉</h2>
    <p>This session belongs to <b><%= fn %></b>.</p>
    <p><%= data %></p>

    <a href="view" class="btn">👤 View Profile</a>
    <a href="logout" class="btn logout">🚪 Logout</a>
</div>

</body>
</html>
