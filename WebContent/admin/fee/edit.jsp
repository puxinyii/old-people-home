<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    Map<String, Object> fee = (Map<String, Object>) request.getAttribute("fee");
    List<Map<String, Object>> elderList = (List<Map<String, Object>>) request.getAttribute("elderList");
    if (fee == null) fee = new HashMap<String, Object>();
    if (elderList == null) elderList = new ArrayList<Map<String, Object>>();
    String elderId = String.valueOf(fee.get("elder_id"));
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>编辑缴费记录</title></head>
<body>
<h2>编辑缴费记录</h2>
<form action="<%=request.getContextPath()%>/FeeServlet" method="post">
    <input type="hidden" name="method" value="update"/>
    <input type="hidden" name="id" value="<%=fee.get("id") == null ? "" : fee.get("id")%>"/>
    <p>
        老人：
        <select name="elder_id" <%= elderList.isEmpty() ? "disabled='disabled'" : "" %>>
            <% for (Map<String, Object> elder : elderList) { %>
            <option value="<%=elder.get("id")%>" <%= String.valueOf(elder.get("id")).equals(elderId) ? "selected='selected'" : "" %>><%=elder.get("elder_name")%></option>
            <% } %>
        </select>
        <% if (elderList.isEmpty()) { %><span style="color:red;">暂无可选老人</span><% } %>
    </p>
    <p>入住记录ID：<input type="text" name="check_in_record_id" value="<%=fee.get("check_in_record_id") == null ? "" : fee.get("check_in_record_id")%>"/></p>
    <p>缴费金额：<input type="text" name="amount" value="<%=fee.get("amount") == null ? "" : fee.get("amount")%>"/></p>
    <p>费用类型：<input type="text" name="fee_type" value="<%=fee.get("fee_type") == null ? "" : fee.get("fee_type")%>"/></p>
    <p>缴费日期：<input type="date" name="fee_date" value="<%=fee.get("fee_date") == null ? "" : fee.get("fee_date")%>"/></p>
    <p>
        <button type="submit" <%= elderList.isEmpty() ? "disabled='disabled'" : "" %>>保存</button>
        <a href="<%=request.getContextPath()%>/FeeServlet?method=list">返回列表</a>
    </p>
</form>
</body>
</html>