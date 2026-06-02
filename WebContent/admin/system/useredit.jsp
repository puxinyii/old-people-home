<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    Map<String, Object> user = (Map<String, Object>) request.getAttribute("user");
    String message = (String) request.getAttribute("message");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改用户</title>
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
        .btn-submit {
            background: #667eea;
            color: white;
            padding: 10px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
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
    </style>
</head>
<body>
<div class="container">
    <h2>修改系统用户</h2>

    <% if(message != null && !message.isEmpty()) { %>
    <div class="message" style="background:#f8d7da;color:#721c24;padding:10px;margin-bottom:20px;"><%= message %></div>
    <% } %>

    <% if(user != null) { %>
    <form action="<%=request.getContextPath()%>/AdminServlet" method="post">
        <input type="hidden" name="method" value="upm">
        <input type="hidden" name="id" value="<%= user.get("id") %>">

        <div class="form-group">
            <label>用户名</label>
            <input type="text" value="<%= user.get("username") %>" disabled>
        </div>

        <div class="form-group">
            <label>密码</label>
            <input type="password" name="password" value="<%= user.get("password") %>" required>
        </div>

        <div class="form-group">
            <label>真实姓名</label>
            <input type="text" name="realname" value="<%= user.get("realname") != null ? user.get("realname") : "" %>">
        </div>

        <div class="form-group">
            <label>性别</label>
            <select name="sex">
                <option value="男" <%= "男".equals(user.get("sex")) ? "selected" : "" %>>男</option>
                <option value="女" <%= "女".equals(user.get("sex")) ? "selected" : "" %>>女</option>
            </select>
        </div>

        <div class="form-group">
            <label>年龄</label>
            <input type="number" name="age" value="<%= user.get("age") != null ? user.get("age") : "" %>">
        </div>

        <div class="form-group">
            <label>地址</label>
            <input type="text" name="address" value="<%= user.get("address") != null ? user.get("address") : "" %>">
        </div>

        <div class="form-group">
            <label>电话</label>
            <input type="text" name="tel" value="<%= user.get("tel") != null ? user.get("tel") : "" %>">
        </div>

        <div class="form-group">
            <label>身份</label>
            <select name="sf">
                <option value="系统管理员" <%= "系统管理员".equals(user.get("sf")) ? "selected" : "" %>>系统管理员</option>
                <option value="普通管理员" <%= "普通管理员".equals(user.get("sf")) ? "selected" : "" %>>普通管理员</option>
            </select>
        </div>

        <button type="submit" class="btn-submit">保存修改</button>
        <a href="<%=request.getContextPath()%>/AdminServlet?method=listm" class="btn-back">返回</a>
    </form>
    <% } else { %>
    <p>用户不存在</p>
    <a href="<%=request.getContextPath()%>/AdminServlet?method=listm" class="btn-back">返回列表</a>
    <% } %>
</div>
</body>
</html>