<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>护工薪资管理</title>
</head>
<body>
<%
    String role = String.valueOf(session.getAttribute("role"));
    List<Map<String,Object>> salaryList = (List<Map<String,Object>>)request.getAttribute("salaryList");
    if (salaryList == null) salaryList = new ArrayList<Map<String,Object>>();
%>
<% if ("admin".equals(role) || "super_admin".equals(role)) { %>
<form action="<%=request.getContextPath()%>/AdminServlet" method="post">
    <input type="hidden" name="method" value="salaryGenerate"/>
    工资月份(yyyy-MM)：<input type="text" name="salary_month"/>
    <button type="submit">批量生成</button>
</form>
<% } %>
<p><a href="<%=request.getContextPath()%>/AdminServlet?method=salaryList">刷新列表</a></p>
<table border="1" cellpadding="8" cellspacing="0" width="100%">
    <tr>
        <th>护工ID</th><th>姓名</th><th>月份</th><th>基础工资</th><th>请假天数</th><th>扣款</th><th>实发</th>
    </tr>
    <% for (Map<String,Object> s : salaryList) { %>
    <tr>
        <td><%=s.get("staff_id")%></td>
        <td><%=s.get("staff_name")%></td>
        <td><%=s.get("salary_month")%></td>
        <td><%=s.get("base_salary")%></td>
        <td><%=s.get("leave_days")%></td>
        <td><%=s.get("deduction")%></td>
        <td><%=s.get("actual_salary")%></td>
    </tr>
    <% } %>
</table>
</body>
</html>