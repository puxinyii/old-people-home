<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String message = (String) request.getAttribute("message");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>新增老人信息</title>
    <style>
        body{font-family:'Microsoft YaHei';background:#f5f5f5;padding:20px}
        .box{max-width:760px;background:#fff;padding:20px;border-radius:8px;margin:0 auto}
        .row{display:flex;gap:12px;margin-bottom:12px}
        .row>div{flex:1}
        label{display:block;margin-bottom:6px}
        input,select{width:100%;padding:8px}
        .btn{padding:8px 16px;text-decoration:none;border:none;border-radius:4px;cursor:pointer}
        .save{background:#4f6bdc;color:#fff}.back{background:#6c757d;color:#fff}
        .msg{margin-bottom:10px;color:#b02a37}
    </style>
</head>
<body>
<div class="box">
    <h4>新增老人信息</h4>
    <% if(message!=null){ %><div class="msg"><%=message%></div><% } %>
    <form action="<%=request.getContextPath()%>/OldmanServlet" method="post">
        <input type="hidden" name="method" value="add"/>
        <div class="row"><div><label>编号</label><input name="oldcode" required></div><div><label>姓名</label><input name="oldname" required></div></div>
        <div class="row"><div><label>性别</label><select name="sex"><option>男</option><option>女</option></select></div><div><label>年龄</label><input name="age" type="number"></div></div>
        <div class="row"><div><label>身份证</label><input name="idcard"></div><div><label>电话</label><input name="phone"></div></div>
        <div class="row"><div><label>地址</label><input name="address"></div><div><label>床位ID</label><input name="bed_id"></div></div>
        <div class="row"><div><label>监护人</label><input name="guardian_name"></div><div><label>监护人电话</label><input name="guardian_phone"></div></div>
        <div class="row"><div><label>入住日期</label><input name="entry_date" placeholder="2026-01-01"></div><div><label>健康状态</label><input name="health_status"></div></div>
        <button class="btn save" type="submit">保存</button>
        <a class="btn back" href="<%=request.getContextPath()%>/OldmanServlet?method=list">返回</a>
    </form>
</div>
</body>
</html>