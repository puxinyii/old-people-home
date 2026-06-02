<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    List<Map<String, Object>> accidentList = (List<Map<String, Object>>) request.getAttribute("accidentList");
    if (accidentList == null) accidentList = new ArrayList<Map<String, Object>>();
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>事故记录管理</title></head>
<body>
<p>
    <a href="<%=request.getContextPath()%>/admin/salary/list.jsp">返回功能导航</a>
    <a href="<%=request.getContextPath()%>/AccidentServlet?method=toAdd">+ 新增事故记录</a>
</p>
<table border="1" cellpadding="8" cellspacing="0" width="100%">
    <tr><th>ID</th><th>老人</th><th>事故描述</th><th>处理结果</th><th>创建时间</th><th>操作</th></tr>
    <% if (!accidentList.isEmpty()) { for (Map<String, Object> a : accidentList) { %>
    <tr>
        <td><%=a.get("id")%></td>
        <td><%=a.get("elder_name")%></td>
        <td><%=a.get("description")%></td>
        <td><%=a.get("result")%></td>
        <td><%=a.get("create_time")%></td>
        <td>
            <a href="<%=request.getContextPath()%>/AccidentServlet?method=toEdit&id=<%=a.get("id")%>">修改</a>
            <a href="<%=request.getContextPath()%>/AccidentServlet?method=delete&id=<%=a.get("id")%>" onclick="return confirm('确定删除吗？')">删除</a>
        </td>
    </tr>
    <% }} else { %>
    <tr><td colspan="6" style="text-align:center">暂无数据</td></tr>
    <% } %>
</table>
</body>
</html>