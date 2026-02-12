<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<style>
    body{
        margin: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #4e73df, #1cc88a);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        animation: fadeIn 1.5s ease-in-out;
    }

    @keyframes fadeIn{
        from{opacity: 0;}
        to{opacity: 1;}
    }

    .box{
        background: #fff;
        padding: 40px;
        width: 400px;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        animation: slideUp 0.9s ease-out;
    }

    @keyframes slideUp{
        from{transform: translateY(50px); opacity: 0;}
        to{transform: translateY(0); opacity: 1;}
    }

    h2{
        color: #4e73df;
        margin-bottom: 20px;
        font-weight: bold;
        animation: glow 2s infinite alternate;
    }

    @keyframes glow{
        from{ text-shadow: 0 0 8px rgba(78,115,223,0.7); }
        to{ text-shadow: 0 0 15px rgba(28,200,138,0.8); }
    }

    a{
        display: block;
        background: #4e73df;
        color: white;
        text-decoration: none;
        padding: 12px;
        margin: 10px 0;
        border-radius: 8px;
        transition: .3s;
        font-size: 16px;
        font-weight: bold;
    }

    a:hover{
        background: #2e59d9;
        transform: scale(1.05);
    }

    .logout{
        background: #e74a3b;
    }

    .logout:hover{
        background: #c0392b;
    }
</style>
</head>

<body>

<div class="box">
    <%
        UserBean ub= (UserBean)application.getAttribute("UserBean");
        out.println("<h2>Welcome, "+ub.getU_fname()+" 👋</h2>");
    %>

    <a href="view">View Profile</a>
    <a href="edit">Edit Profile</a>
    <a class="logout" href="logout">Logout</a>
</div>

</body>
</html>