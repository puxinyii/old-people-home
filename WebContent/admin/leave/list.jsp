<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    List<Map<String, Object>> oldmanList = (List<Map<String, Object>>) request.getAttribute("oldmanList");
    if (oldmanList == null) oldmanList = new ArrayList<Map<String, Object>>();
    String role = String.valueOf(session.getAttribute("role"));
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>老人信息管理</title>
</head>
<body>
<% if ("admin".equals(role) || "super_admin".equals(role)) { %>
<a href="<%=request.getContextPath()%>/admin/oldman/add.jsp">+ 添加老人</a>
<% } %>
<table border="1" cellpadding="8" cellspacing="0" width="100%">
    <tr>
        <th>老人编号</th><th>姓名</th><th>性别</th><th>年龄</th><th>电话</th><th>身份证号</th><th>床位ID</th><th>护工ID</th><th>状态</th><th>创建时间</th><th>操作</th>
    </tr>
    <% if(!oldmanList.isEmpty()) { for(Map<String,Object> oldman : oldmanList) { %>
    <tr>
        <td><%= oldman.get("elder_code") %></td>
        <td><%= oldman.get("elder_name") %></td>
        <td><%= oldman.get("sex") %></td>
        <td><%= oldman.get("age") %></td>
        <td><%= oldman.get("phone") %></td>
        <td><%= oldman.get("id_card") %></td>
        <td><%= oldman.get("bed_id") %></td>
        <td><%= oldman.get("assigned_staff_id") %></td>
        <td><%= oldman.get("status") %></td>
        <td><%= oldman.get("create_time") %></td>
        <td>
            <% if ("admin".equals(role) || "super_admin".equals(role)) { %>
            <a href="<%=request.getContextPath()%>/OldmanServlet?method=toEdit&id=<%= oldman.get("id") %>">修改</a>
            <a href="<%=request.getContextPath()%>/OldmanServlet?method=delete&id=<%= oldman.get("id") %>" onclick="return confirm('确定删除吗？')">删除</a>
            <% } else { %>
            -
            <% } %>
        </td>
    </tr>
    <% }} else { %>
    <tr><td colspan="11" style="text-align:center">暂无数据</td></tr>
    <% } %>
</table>
</body>
</html>
