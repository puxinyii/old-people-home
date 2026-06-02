<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<% Map<String,Object> leave=(Map<String,Object>)request.getAttribute("leave"); %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改老人请假</title>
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
    <div class="title">修改老人请假</div>
    <form action="<%=request.getContextPath()%>/OldmanLeaveServlet" method="post">
        <input type="hidden" name="method" value="update"/>
        <input type="hidden" name="id" value="<%=leave.get("id")%>"/>

        <div class="form-grid">
            <div class="form-item"><label>老人ID</label><input value="<%=leave.get("oldman_id")%>" readonly></div>
            <div class="form-item"><label>老人姓名</label><input value="<%=leave.get("oldman_name")%>" readonly></div>
            <div class="form-item"><label>开始日期</label><input name="leave_start" value="<%=leave.get("leave_start")%>"></div>
            <div class="form-item"><label>结束日期</label><input name="leave_end" value="<%=leave.get("leave_end")%>"></div>
            <div class="form-item">
                <label>状态</label>
                <select name="status">
                    <option <%= "待审批".equals(String.valueOf(leave.get("status")))?"selected":"" %>>待审批</option>
                    <option <%= "已批准".equals(String.valueOf(leave.get("status")))?"selected":"" %>>已批准</option>
                    <option <%= "已拒绝".equals(String.valueOf(leave.get("status")))?"selected":"" %>>已拒绝</option>
                </select>
            </div>
            <div class="form-item"><label>审批人</label><input name="approver" value="<%=leave.get("approver")==null?"":leave.get("approver")%>"></div>
            <div class="form-item"><label>备注</label><input name="remark" value="<%=leave.get("remark")==null?"":leave.get("remark")%>"></div>
            <div class="form-item" style="grid-column:1/3"><label>请假原因</label><input name="leave_reason" value="<%=leave.get("leave_reason")==null?"":leave.get("leave_reason")%>"></div>
        </div>

        <div class="actions">
            <button class="btn btn-save" type="submit">保存</button>
            <a class="btn btn-back" href="<%=request.getContextPath()%>/OldmanLeaveServlet?method=list">返回</a>
        </div>
    </form>
</div>
</body>
</html>