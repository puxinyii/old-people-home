<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<% List<Map<String,Object>> bedList=(List<Map<String,Object>>)request.getAttribute("bedList"); %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>床位管理</title>
    <style>
        body{font-family:'Microsoft YaHei',sans-serif;padding:14px;background:#f5f6fa;}
        .card{background:#fff;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.08);padding:14px;}
        .btn-add{background:#28a745;color:#fff;padding:8px 16px;border-radius:5px;text-decoration:none;display:inline-block;margin-bottom:12px}
        table{width:100%;border-collapse:collapse;overflow:hidden;border-radius:8px}
        thead th{background:linear-gradient(90deg,#6278db,#5f6fd6);color:#fff;padding:12px;text-align:left}
        td{padding:12px;border-bottom:1px solid #eee}
        tr:hover td{background:#f8f9fb}
        .btn-edit{background:#ffc107;color:#333;padding:4px 10px;border-radius:4px;text-decoration:none}
        .btn-del{background:#dc3545;color:#fff;padding:4px 10px;border-radius:4px;text-decoration:none;margin-left:6px}
        .empty{color:#999;text-align:center;padding:24px}
    </style>
</head>
<body>
<div class="card">
    <a class="btn-add" href="<%=request.getContextPath()%>/BedServlet?method=toAdd">+ 新增床位</a>
    <table>
        <thead>
        <tr><th>床位号</th><th>房间号</th><th>类型</th><th>状态</th><th>价格</th><th>操作</th></tr>
        </thead>
        <tbody>
        <% if(bedList!=null && !bedList.isEmpty()){ for(Map<String,Object> b:bedList){ %>
        <tr>
            <td><%=b.get("bed_no")%></td>
            <td><%=b.get("room_no")%></td>
            <td><%=b.get("bed_type")%></td>
            <td><%=b.get("status")%></td>
            <td><%=b.get("price")%></td>
            <td>
                <a class="btn-edit" href="<%=request.getContextPath()%>/BedServlet?method=toEdit&id=<%=b.get("id")%>">修改</a>
                <a class="btn-del" href="<%=request.getContextPath()%>/BedServlet?method=delete&id=<%=b.get("id")%>" onclick="return confirm('确定删除?')">删除</a>
            </td>
        </tr>
        <% }} else { %>
        <tr><td class="empty" colspan="6">暂无数据</td></tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>