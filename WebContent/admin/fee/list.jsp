<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    List<Map<String, Object>> feeList = (List<Map<String, Object>>) request.getAttribute("feeList");
    if (feeList == null) feeList = new ArrayList<Map<String, Object>>();
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>入住费用管理</title></head>
<body>
<p>
    <a href="<%=request.getContextPath()%>/admin/index.jsp">返回首页</a>
    <a href="<%=request.getContextPath()%>/FeeServlet?method=toAdd">+ 新增缴费记录</a>
</p>
<table border="1" cellpadding="8" cellspacing="0" width="100%">
    <tr><th>ID</th><th>老人</th><th>入住记录ID</th><th>金额</th><th>类型</th><th>日期</th><th>创建时间</th><th>操作</th></tr>
    <% if (!feeList.isEmpty()) { for (Map<String, Object> f : feeList) { %>
    <tr>
        <td><%=f.get("id")%></td>
        <td><%=f.get("elder_name")%></td>
        <td><%=f.get("check_in_record_id")%></td>
        <td><%=f.get("amount")%></td>
        <td><%=f.get("fee_type")%></td>
        <td><%=f.get("fee_date")%></td>
        <td><%=f.get("create_time")%></td>
        <td>
            <a href="<%=request.getContextPath()%>/FeeServlet?method=toEdit&id=<%=f.get("id")%>">修改</a>
            <a href="<%=request.getContextPath()%>/FeeServlet?method=delete&id=<%=f.get("id")%>" onclick="return confirm('确定删除吗？')">删除</a>
        </td>
    </tr>
    <% }} else { %>
    <tr><td colspan="8" style="text-align:center">暂无数据</td></tr>
    <% } %>
</table>
</body>
</html>