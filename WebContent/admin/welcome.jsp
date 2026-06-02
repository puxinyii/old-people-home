<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>欢迎页</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Microsoft YaHei', 'SimHei', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .welcome-container {
            text-align: center;
            color: white;
            padding: 40px;
        }

        .welcome-title {
            font-size: 48px;
            font-weight: bold;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
            letter-spacing: 4px;
        }

        .welcome-subtitle {
            font-size: 28px;
            margin-bottom: 40px;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.2);
        }

        .welcome-quote {
            font-size: 20px;
            margin-bottom: 60px;
            opacity: 0.9;
            font-style: italic;
        }

        .welcome-footer {
            position: fixed;
            bottom: 20px;
            left: 0;
            right: 0;
            text-align: center;
            font-size: 12px;
            opacity: 0.7;
            color: white;
        }

        .decorative-line {
            width: 100px;
            height: 3px;
            background: rgba(255,255,255,0.5);
            margin: 30px auto;
            border-radius: 3px;
        }

        .heart-icon {
            font-size: 30px;
            margin: 20px 0;
            animation: pulse 1.5s ease infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); opacity: 1; }
            50% { transform: scale(1.1); opacity: 0.8; }
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .animated {
            animation: fadeInUp 0.8s ease-out;
        }
    </style>
</head>
<body>
<div class="welcome-container animated">
    <div class="welcome-title">养老院管理信息系统</div>
    <div class="welcome-subtitle">欢迎光临</div>
    <div class="decorative-line"></div>
    <div class="welcome-quote">老存高远 携手奋进</div>
    <div class="welcome-quote" style="font-size: 18px;">用青春托起中国梦</div>
    <div class="heart-icon">❤️</div>
    <div class="welcome-footer">养老院管理信息系统 | 用心服务 关爱老人</div>
</div>
</body>
</html>