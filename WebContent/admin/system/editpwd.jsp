<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改密码</title>
    <style>
        body {
            font-family: 'Microsoft YaHei', sans-serif;
            background: #f5f5f5;
            padding: 20px;
        }
        .form-container {
            max-width: 500px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #333;
        }
        .form-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        .btn-submit {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }
        .btn-submit:hover {
            opacity: 0.9;
        }
        .message {
            margin-top: 15px;
            padding: 10px;
            border-radius: 5px;
            text-align: center;
        }
        .success {
            background: #d4edda;
            color: #155724;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
        }
    </style>
</head>
<body>
<div class="form-container">
    <h4 style="text-align:center; margin-bottom:30px;">密码信息管理</h4>
    <form action="<%=request.getContextPath()%>/AdminServlet" method="post">
        <input type="hidden" name="method" value="uppwd">
        <div class="form-group">
            <label>原始密码：</label>
            <input type="password" name="oldpwd" required>
        </div>
        <div class="form-group">
            <label>新密码：</label>
            <input type="password" name="newpwd" required>
        </div>
        <div class="form-group">
            <label>确认新密码：</label>
            <input type="password" name="renewpwd" required>
        </div>
        <button type="submit" class="btn-submit">确认修改</button>
    </form>
    <% if(request.getAttribute("message") != null) { %>
    <div class="message ${message.contains('成功') ? 'success' : 'error'}">
        ${message}
    </div>
    <% } %>
</div>
</body>
</html>