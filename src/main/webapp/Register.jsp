<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Message Page</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: "Poppins", sans-serif;
        background: linear-gradient(135deg, #4e54c8, #8f94fb);
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        height: 100vh;
        color: #fff;
    }

    .msg-box {
        background: rgba(255, 255, 255, 0.2);
        backdrop-filter: blur(10px);
        padding: 30px 50px;
        border-radius: 12px;
        box-shadow: 0 8px 15px rgba(0,0,0,0.2);
        text-align: center;
        margin-bottom: 20px;
    }

    .msg-box h1 {
        font-size: 28px;
        margin: 0;
        text-transform: uppercase;
        letter-spacing: 2px;
    }

    .btn-home {
        padding: 12px 25px;
        border: none;
        border-radius: 6px;
        background-color: #fff;
        color: #4e54c8;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        text-decoration: none;
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }

    .btn-home:hover {
        background-color: #ececec;
    }
</style>

</head>
<body>

<%
String data = (String)request.getAttribute("msg");
%>

<div class="msg-box">
    <h1><%= data != null ? data : "No Message Available" %></h1>
</div>

<a href="index.html" class="btn-home">Go to Home</a>

</body>
</html>