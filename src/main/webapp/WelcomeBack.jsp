<%--
  Created by IntelliJ IDEA.
  User: dinhx
  Date: 11/30/2025
  Time: 4:46 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome Back - Murach Survey</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .welcome-container {
            text-align: center;
            padding: 60px 40px;
        }

        .welcome-icon {
            font-size: 80px;
            margin-bottom: 20px;
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-20px); }
        }

        .welcome-message {
            color: #333;
            margin-bottom: 30px;
        }

        .welcome-message h1 {
            font-size: 36px;
            color: #667eea;
            margin-bottom: 15px;
            border: none;
            padding: 0;
        }

        .welcome-message .user-name {
            font-size: 28px;
            color: #764ba2;
            font-weight: bold;
            display: inline-block;
            margin: 10px 0;
        }

        .info-box {
            background: linear-gradient(135deg, #667eea15 0%, #764ba215 100%);
            padding: 25px;
            border-radius: 15px;
            margin: 30px 0;
            border-left: 5px solid #667eea;
        }

        .info-box p {
            font-size: 16px;
            color: #555;
            line-height: 1.8;
            margin: 10px 0;
        }

        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 15px 35px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
        }

        .btn-secondary {
            background: white;
            color: #667eea;
            border: 2px solid #667eea;
        }

        .btn-secondary:hover {
            background: #667eea;
            color: white;
            transform: translateY(-3px);
        }

        .user-info-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin: 20px 0;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            border: 2px solid #e0e0e0;
        }

        .user-info-card h3 {
            color: #667eea;
            margin-bottom: 15px;
            font-size: 20px;
        }

        .user-detail {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #f0f0f0;
        }

        .user-detail:last-child {
            border-bottom: none;
        }

        .user-detail span:first-child {
            color: #666;
            font-weight: 500;
        }

        .user-detail span:last-child {
            color: #333;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <main>
        <header>
            <img src="Murach_image.jpg" alt="Murach Logo" class="logo">
        </header>

        <div class="welcome-container">
            <div class="welcome-icon">👋</div>

            <div class="welcome-message">
                <h1>Welcome Back!</h1>
                <c:if test="${cookie.firstNameCookie.value != null}">
                    <span class="user-name">
                        <c:out value='${cookie.firstNameCookie.value}'/>
                        <c:out value='${cookie.lastNameCookie.value}'/>
                    </span>
                </c:if>
            </div>

            <div class="info-box">
                <p>✅ We found your information in our system!</p>
                <p>📊 No need to fill out the survey again.</p>
                <p>💾 Your data is securely stored.</p>
            </div>

            <c:if test="${cookie.emailCookie.value != null}">
                <div class="user-info-card">
                    <h3>Your Saved Information</h3>
                    <div class="user-detail">
                        <span>Email:</span>
                        <span><c:out value='${cookie.emailCookie.value}'/></span>
                    </div>
                    <div class="user-detail">
                        <span>Name:</span>
                        <span>
                            <c:out value='${cookie.firstNameCookie.value}'/>
                            <c:out value='${cookie.lastNameCookie.value}'/>
                        </span>
                    </div>
                </div>
            </c:if>

            <div class="action-buttons">
                <a href="index.html" class="btn btn-primary">Update Information</a>
                <a href="#" onclick="clearCookies()" class="btn btn-secondary">Clear My Data</a>
            </div>
        </div>
    </main>

    <script>
        function clearCookies() {
            if(confirm('Are you sure you want to clear your saved information?')) {
                document.cookie = "emailCookie=; expires=Thu, 01 Jan 1970 00:00:00 UTC; path=/;";
                document.cookie = "firstNameCookie=; expires=Thu, 01 Jan 1970 00:00:00 UTC; path=/;";
                document.cookie = "lastNameCookie=; expires=Thu, 01 Jan 1970 00:00:00 UTC; path=/;";
                window.location.href = 'index.html';
            }
        }
    </script>
</body>
</html>
