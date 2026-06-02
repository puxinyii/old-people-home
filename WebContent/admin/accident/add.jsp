<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    List<Map<String, Object>> elderList = (List<Map<String, Object>>) request.getAttribute("elderList");
    if (elderList == null) elderList = new ArrayList<Map<String, Object>>();
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>新增事故记录</title></head>
<body>
<h2>新增事故记录</h2>
<form action="<%=request.getContextPath()%>/AccidentServlet" method="post">
    <input type="hidden" name="method" value="add"/>
    <p>
        老人：
        <select name="elder_id" <%= elderList.isEmpty() ? "disabled='disabled'" : "" %>>
            <% for (Map<String, Object> elder : elderList) { %>
            <option value="<%=elder.get("id")%>"><%=elder.get("elder_name")%></option>
            <% } %>
        </select>
        <% if (elderList.isEmpty()) { %><span style="color:red;">暂无可选老人</span><% } %>
    </p>
    <p>事故描述：<textarea name="description" rows="5" cols="60"></textarea></p>
    <p>处理结果：<textarea name="result" rows="5" cols="60"></textarea></p>
    <p>
        <button type="submit" <%= elderList.isEmpty() ? "disabled='disabled'" : "" %>>保存</button>
        <a href="<%=request.getContextPath()%>/AccidentServlet?method=list">返回列表</a>
    </p>
</form>
</body>
</html>