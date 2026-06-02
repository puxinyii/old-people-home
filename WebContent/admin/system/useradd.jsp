<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String message = (String) request.getAttribute("message");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>新增用户</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Microsoft YaHei', sans-serif;
            background: #f5f5f5;
            padding: 20px;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h2 {
            color: #333;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #667eea;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #667eea;
        }
        .btn-submit {
            background: #667eea;
            color: white;
            padding: 10px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }
        .btn-submit:hover {
            background: #5a67d8;
        }
        .btn-back {
            background: #6c757d;
            color: white;
            padding: 10px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            margin-left: 10px;
        }
        .message {
            margin-bottom: 20px;
            padding: 10px;
            border-radius: 5px;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>新增系统用户</h2>

    <% if(message != null && !message.isEmpty()) { %>
    <div class="message error"><%= message %></div>
    <% } %>

    <form action="<%=request.getContextPath()%>/AdminServlet" method="post">
        <input type="hidden" name="method" value="addm">

        <div class="form-group">
            <label>用户名 *</label>
            <input type="text" name="username" required>
        </div>

        <div class="form-group">
            <label>密码 *</label>
            <input type="password" name="password" required>
        </div>

        <div class="form-group">
            <label>真实姓名</label>
            <input type="text" name="realname">
        </div>

        <div class="form-group">
            <label>性别</label>
            <select name="sex">
                <option value="男">男</option>
                <option value="女">女</option>
            </select>
        </div>

        <div class="form-group">
            <label>年龄</label>
            <input type="number" name="age">
        </div>

        <div class="form-group">
            <label>地址</label>
            <input type="text" name="address">
        </div>

        <div class="form-group">
            <label>电话</label>
            <input type="text" name="tel">
        </div>

        <div class="form-group">
            <label>身份</label>
            <select name="sf">
                <option value="系统管理员">系统管理员</option>
                <option value="普通管理员">普通管理员</option>
            </select>
        </div>

        <button type="submit" class="btn-submit">保存</button>
        <a href="<%=request.getContextPath()%>/AdminServlet?method=listm" class="btn-back">返回</a>
    </form>
</div>
</body>
</html>