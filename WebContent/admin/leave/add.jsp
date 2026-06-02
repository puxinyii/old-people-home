<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    List<Map<String,Object>> oldmanList=(List<Map<String,Object>>)request.getAttribute("oldmanList");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>新增老人请假</title>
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
    <script>
        function syncOldmanName(sel){
            var txt = sel.options[sel.selectedIndex] ? sel.options[sel.selectedIndex].text : '';
            document.getElementById('oldman_name').value = txt;
        }
    </script>
</head>
<body>
<div class="card">
    <div class="title">新增老人请假</div>
    <form action="<%=request.getContextPath()%>/OldmanLeaveServlet" method="post">
        <input type="hidden" name="method" value="add"/>
        <input type="hidden" id="oldman_name" name="oldman_name" value="<%= (oldmanList!=null && !oldmanList.isEmpty()) ? oldmanList.get(0).get("oldname") : "" %>"/>

        <div class="form-grid">
            <div class="form-item">
                <label>老人</label>
                <select name="oldman_id" onchange="syncOldmanName(this)">
                    <% if(oldmanList!=null){ for(Map<String,Object> o:oldmanList){ %>
                    <option value="<%=o.get("id")%>"><%=o.get("oldname")%></option>
                    <% }} %>
                </select>
            </div>
            <div class="form-item">
                <label>状态</label>
                <select name="status">
                    <option>待审批</option>
                    <option>已批准</option>
                    <option>已拒绝</option>
                </select>
            </div>
            <div class="form-item"><label>开始日期</label><input name="leave_start" placeholder="2026-06-01"></div>
            <div class="form-item"><label>结束日期</label><input name="leave_end" placeholder="2026-06-02"></div>
            <div class="form-item"><label>审批人</label><input name="approver"></div>
            <div class="form-item"><label>备注</label><input name="remark"></div>
            <div class="form-item" style="grid-column:1/3"><label>请假原因</label><input name="leave_reason"></div>
        </div>

        <div class="actions">
            <button class="btn btn-save" type="submit">保存</button>
            <a class="btn btn-back" href="<%=request.getContextPath()%>/OldmanLeaveServlet?method=list">返回</a>
        </div>
    </form>
</di