<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>养老院管理信息系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: 'Microsoft YaHei', sans-serif;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .login-container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            width: 400px;
            padding: 40px;
        }
        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .login-header h1 {
            color: #333;
            font-size: 24px;
            margin-bottom: 10px;
        }
        .login-header p {
            color: #666;
            font-size: 14px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #667eea;
        }
        .btn-login {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: transform 0.3s;
        }
        .btn-login:hover {
            transform: translateY(-2px);
        }
        .message {
            margin-top: 15px;
            padding: 10px;
            background: #fee;
            color: #c33;
            border-radius: 5px;
            text-align: center;
            display: ${empty message ? 'none' : 'block'};
        }
    </style>
</head>
<body>
<div class="login-container">
    <div class="login-header">
        <h1>养老院管理信息系统</h1>
        <p>用青春托起中国梦</p>
    </div>
    <form action="AdminServlet" method="post">
        <input type="hidden" name="method" value="one">
        <div class="form-group">
            <label>登录账号：</label>
            <input type="text" name="username" required>
        </div>
        <div class="form-group">
            <label>登录密码：</label>
            <input type="password" name="password" required>
        </div>
        <div class="form-group">
            <label>用户身份：</label>
            <select name="sf">
                <option value="super_admin">系统管理员</option>
                <option value="admin">普通管理员</option>
                <option value="staff">护工</option>
            </select>
        </div>
        <button type="submit" class="btn-login">点击登录</button>
        <div class="message">${message}</div>
    </form>
</div>
</body>
</html>