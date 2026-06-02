<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<% Map<String,Object> bed=(Map<String,Object>)request.getAttribute("bed"); %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改床位</title>
    <style>
        body{font-family:'Microsoft YaHei',sans-serif;padding:14px;background:#f5f6fa;}
        .card{max-width:900px;background:#fff;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,.08);padding:18px;}
        .title{font-size:20px;font-weight:700;margin-bottom:14px;color:#2d3a4b}
        .form-grid{display:grid;grid-template-columns:1fr 1fr;gap:12px 16px}
        .form-item label{display:block;margin-bottom:6px;color:#4b5563}
        .form-item input,.form-item select{width:100%;padding:10px;border:1px solid #dfe3ea;border-radius:6px}
        .actions{margin-top:16px}
        .btn{display:inline-block;padding:8px 16px;border-radius:5px;text-decoration:none;border:none;cursor:pointer}
        .btn-save{background:#4f6bdc;color:#fff}
        .btn-back{background:#6c757d;color:#fff;margin-left:8px}
    </style>
</head>
<body>
<div class="card">
    <div class="title">修改床位</div>
    <form action="<%=request.getContextPath()%>/BedServlet" method="post">
        <input type="hidden" name="method" value="update"/>
        <input type="hidden" name="id" value="<%=bed.get("id")%>"/>
        <div class="form-grid">
            <div class="form-item"><label>床位号</label><input name="bed_no" value="<%=bed.get("bed_no")%>" readonly></div>
            <div class="form-item"><label>房间号</label><input name="room_no" value="<%=bed.get("room_no")%>"></div>
            <div class="form-item"><label>床位类型</label><input name="bed_type" value="<%=bed.get("bed_type")%>"></div>
            <div class="form-item"><label>状态</label>
                <select name="status">
                    <option <%= "空闲".equals(String.valueOf(bed.get("status")))? "selected":"" %>>空闲</option>
                    <option <%= "占用".equals(String.valueOf(bed.get("status")))? "selected":"" %>>占用</option>
                </select>
            </div>
            <div class="form-item"><label>价格</label><input name="price" value="<%=bed.get("price")%>"></div>
            <div class="form-item"><label>备注</label><input name="remark" value="<%=bed.get("remark")%>"></div>
        </div>
        <div class="actions">
            <button class="btn btn-save" type="submit">保存</button>
            <a class="btn btn-back" href="<%=request.getContextPath()%>/BedServlet?method=list">返回</a>
        </div>
    </form>
</div>
</body>
</html>