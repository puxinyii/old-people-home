<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    List<Map<String, Object>> userList = (List<Map<String, Object>>) request.getAttribute("userList");
    String message = (String) request.getAttribute("message");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>系统用户管理</title>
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
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #667eea;
        }
        .header h2 {
            color: #333;
        }
        .btn-add {
            background: #28a745;
            color: white;
            padding: 8px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn-add:hover {
            background: #218838;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }
        th {
            background: #667eea;
            color: white;
            font-weight: 500;
        }
        tr:hover {
            background: #f8f9fa;
        }
        .btn-edit {
            background: #ffc107;
            color: #333;
            padding: 5px 12px;
            border-radius: 3px;
            text-decoration: none;
            margin-right: 5px;
            display: inline-block;
        }
        .btn-delete {
            background: #dc3545;
            color: white;
            padding: 5px 12px;
            border-radius: 3px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-edit:hover {
            background: #e0a800;
        }
        .btn-delete:hover {
            background: #c82333;
        }
        .message {
            margin-bottom: 20px;
            padding: 10px;
            background: #d4edda;
            color: #155724;
            border-radius: 5px;
        }
        .empty {
            text-align: center;
            color: #999;
            padding: 40px;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h4>系统用户管理</h4>
        <a href="<%=request.getContextPath()%>/AdminServlet?method=toAddm" class="btn-add">+ 新增用户</a>
    </div>

    <% if(message != null && !message.isEmpty()) { %>
    <div class="message"><%= message %></div>
    <% } %>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>用户名</th>
            <th>真实姓名</th>
            <th>性别</th>
            <th>年龄</th>
            <th>电话</th>
            <th>身份</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <% if(userList != null && !userList.isEmpty()) {
            for(Map<String, Object> user : userList) { %>
        <tr>
            <td><%= user.get("id") %></td>
            <td><%= user.get("username") %></td>
            <td><%= user.get("realname") %></td>
            <td><%= user.get("sex") %></td>
            <td><%= user.get("age") %></td>
            <td><%= user.get("tel") %></td>
            <td><%= user.get("sf") %></td>
            <td>
                <a href="<%=request.getContextPath()%>/AdminServlet?method=toUpm&id=<%= user.get("id") %>" class="btn-edit">修改</a>
                <a href="<%=request.getContextPath()%>/AdminServlet?method=delm&id=<%= user.get("id") %>" class="btn-delete" onclick="return confirm('确定删除该用户吗？')">删除</a>
            </td>
        </tr>
        <%  }
        } else { %>
        <tr>
            <td colspan="8" class="empty">暂无数据</td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>