<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>

<style>
    /* Background animation */
    body {
        margin: 0;
        font-family: 'Poppins', sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(120deg, #4e73df, #1cc88a, #36b9cc);
        background-size: 300% 300%;
        animation: gradientShift 6s infinite alternate;
    }

    @keyframes gradientShift {
        from { background-position: left; }
        to { background-position: right; }
    }

    /* Floating bubbles for graphics */
    .bubble {
        position: absolute;
        border-radius: 50%;
        background: rgba(78,115,223,0.2);
        animation: float 6s infinite ease-in-out;
        z-index: 0;
    }
    .bubble:nth-child(1){width:80px;height:80px;top:-30px;left:-30px;animation-delay:0s;}
    .bubble:nth-child(2){width:120px;height:120px;bottom:-40px;right:-40px;animation-delay:2s;}

    @keyframes float {
        0%,100%{transform:translateY(0);}
        50%{transform:translateY(-15px);}
    }

    /* Main container card */
    .edit-card {
        background: #fff;
        padding: 40px;
        width: 450px;
        border-radius: 20px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.25);
        position: relative;
        text-align: center;
        animation: slideUp 1s ease-in-out;
    }

    @keyframes slideUp {
        from { transform: translateY(40px); opacity: 0; }
        to { transform: translateY(0); opacity: 1; }
    }

    h2 {
        color: #4e73df;
        margin-bottom: 10px;
        font-size: 24px;
        font-weight: bold;
        animation: glow 2s infinite alternate;
    }

    @keyframes glow {
        from { text-shadow: 0 0 10px rgba(78,115,223,0.6); }
        to { text-shadow: 0 0 15px rgba(28,200,138,0.8); }
    }

    label {
        display: block;
        text-align: left;
        font-weight: bold;
        color: #333;
        margin: 10px 0 5px;
    }

    input[type="text"], input[type="email"], input[type="number"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 15px;
        box-sizing: border-box;
        transition: 0.3s;
    }

    input:focus {
        border-color: #4e73df;
        box-shadow: 0 0 5px rgba(78,115,223,0.5);
        outline: none;
    }

    .btn {
        background: #1cc88a;
        color: white;
        border: none;
        padding: 12px 20px;
        border-radius: 10px;
        cursor: pointer;
        font-size: 16px;
        font-weight: bold;
        transition: 0.3s;
        margin-top: 15px;
        width: 100%;
    }

    .btn:hover {
        background: #17a673;
        transform: scale(1.05);
    }

    p {
        color: #555;
        margin-bottom: 15px;
        font-size: 15px;
    }
</style>
</head>

<body>

<div class="edit-card">
    <div class="bubble"></div>
    <div class="bubble"></div>

    <%
        UserBean ub  = (UserBean)application.getAttribute("UserBean");
        String fn = (String)request.getAttribute("fname");
    %>

    <h2>Edit Your Profile</h2>
    <p>This session belongs to <b><%= fn %></b></p>

    <form action="update" method="post">
        <label>First Name</label>
        <input type="text" name="f_name" value="<%= ub.getU_fname() %>" required>

        <label>Last Name</label>
        <input type="text" name="l_name" value="<%= ub.getU_lname() %>" required>

        <label>Email</label>
        <input type="email" name="mail_id" value="<%= ub.getU_mail() %>" required>

        <label>Phone</label>
        <input type="text" name="phn_no" value="<%= ub.getU_phone() %>" required>

        <button type="submit" class="btn">Update Profile</button>
    </form>
</div>

</body>
</html>
