<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String role = String.valueOf(session.getAttribute("role"));
    String realName = String.valueOf(session.getAttribute("real_name"));
    if (role == null || "null".equals(role)) role = "";
    if (realName == null || "null".equals(realName)) realName = "用户";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>养老院管理系统后台首页</title>
    <style>
        *{box-sizing:border-box;margin:0;padding:0;}
        body{font-family:'Microsoft YaHei',sans-serif;background:#f5f7fb;color:#333;}
        .header{background:linear-gradient(135deg,#4f6ef7,#6f86ff);color:#fff;padding:24px 32px;box-shadow:0 2px 10px rgba(0,0,0,.08);}
        .header h1{font-size:28px;margin-bottom:8px;}
        .header p{opacity:.95;font-size:14px;}
        .container{max-width:1200px;margin:24px auto;padding:0 16px;}
        .topbar{display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;gap:12px;flex-wrap:wrap;}
        .topbar .info{font-size:14px;color:#666;}
        .actions a{display:inline-block;margin-right:10px;text-decoration:none;padding:8px 14px;border-radius:6px;background:#fff;border:1px solid #dbe2f0;color:#3550d8;}
        .grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:18px;}
        .card{background:#fff;border-radius:14px;padding:20px;box-shadow:0 6px 20px rgba(31,45,61,.08);border:1px solid #eef2f8;}
        .card h3{font-size:18px;margin-bottom:8px;color:#22304d;}
        .card p{font-size:13px;color:#6b7280;line-height:1.7;margin-bottom:16px;min-height:44px;}
        .card a{display:inline-block;text-decoration:none;background:#4f6ef7;color:#fff;padding:9px 16px;border-radius:8px;}
        .footer{margin-top:28px;text-align:center;color:#9aa3b2;font-size:12px;}
    </style>
</head>
<body>
<div class="header">
    <h1>养老院管理信息系统</h1>
    <p>后台首页 / 功能导航</p>
</div>
<div class="container">
    <div class="topbar">
        <div class="info">欢迎你，<strong><%=realName%></strong>（角色：<%=role%>）</div>
        <div class="actions">
            <a href="<%=request.getContextPath()%>/admin/welcome.jsp">欢迎页</a>
            <a href="<%=request.getContextPath()%>/admin/system/editpwd.jsp">修改密码</a>
            <a href="<%=request.getContextPath()%>/AdminServlet?method=adminexit">退出登录</a>
        </div>
    </div>
    <div class="grid">
        <% if ("super_admin".equals(role)) { %>
        <div class="card">
            <h3>员工管理</h3>
            <p>管理员工账号、角色、启用禁用、重置密码等系统管理员专属操作。</p>
            <a href="<%=request.getContextPath()%>/AdminServlet?method=listm">进入模块</a>
        </div>
        <% } %>
        <% if ("admin".equals(role) || "super_admin".equals(role)) { %>
        <div class="card">
            <h3>老人管理</h3>
            <p>查看、新增、编辑、删除老人信息，并维护责任护工与基本档案。</p>
            <a href="<%=request.getContextPath()%>/OldmanServlet?method=list">进入模块</a>
        </div>
        <div class="card">
            <h3>床位管理</h3>
            <p>维护床位信息，支持新增、编辑、删除，以及入住退住相关业务。</p>
            <a href="<%=request.getContextPath()%>/BedServlet?method=list">进入模块</a>
        </div>
        <div class="card">
            <h3>请假管理</h3>
            <p>审批护工请假申请，查看全部请假记录和当前审批状态。</p>
            <a href="<%=request.getContextPath()%>/OldmanLeaveServlet?method=list">进入模块</a>
        </div>
        <div class="card">
            <h3>薪资管理</h3>
            <p>按月查看护工薪资记录，并支持批量生成工资数据。</p>
            <a href="<%=request.getContextPath()%>/AdminServlet?method=salaryList">进入模块</a>
        </div>
        <div class="card">
            <h3>事故记录</h3>
            <p>维护老人事故记录，支持新增、编辑、删除和列表查看。</p>
            <a href="<%=request.getContextPath()%>/AccidentServlet?method=list">进入模块</a>
        </div>
        <div class="card">
            <h3>费用管理</h3>
            <p>维护老人入住缴费记录，支持新增、编辑、删除和列表查询。</p>
            <a href="<%=request.getContextPath()%>/FeeServlet?method=list">进入模块</a>
        </div>
        <% } %>
        <% if ("staff".equals(role)) { %>
        <div class="card">
            <h3>我的老人</h3>
            <p>查看我负责的老人信息，并维护允许修改的联系方式字段。</p>
            <a href="<%=request.getContextPath()%>/OldmanServlet?method=myList">进入模块</a>
        </div>
        <div class="card">
            <h3>我的请假</h3>
            <p>提交请假申请、查看审批状态。</p>
            <a href="<%=request.getContextPath()%>/OldmanLeaveServlet?method=list">进入模块</a>
        </div>
        <div class="card">
            <h3>我的薪资</h3>
            <p>按月份查看我自己的工资明细，仅支持只读查看。</p>
            <a href="<%=request.getContextPath()%>/AdminServlet?method=salaryList">进入模块</a>
        </div>
        <div class="card">
            <h3>护理记录</h3>
            <p>查看并维护我创建的健康护理记录，仅可操作本人数据。</p>
            <a href="<%=request.getContextPath()%>/OldmanServlet?method=careList">进入模块</a>
        </div>
        <% } %>
    </div>
    <div class="footer">养老院管理信息系统后台首页</div>
</div>
</body>
</html>