<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 13/07/2025
  Time: 22:54
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Page Not Found | Bank Application</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .error-container {
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #f8f9fa;
        }
        .error-card {
            border-top: 4px solid #dc3545;
            max-width: 600px;
            text-align: center;
        }
        .error-icon {
            font-size: 5rem;
            color: #dc3545;
            margin-bottom: 1.5rem;
        }
        .bank-brand {
            color: #2c3e50;
            font-weight: 700;
            margin-bottom: 2rem;
        }
        .btn-home {
            padding: 10px 25px;
            border-radius: 30px;
        }
    </style>
</head>
<body>
<div class="error-container">
    <div class="card shadow error-card">
        <div class="card-body p-5">
            <div class="error-icon">
                <i class="fas fa-exclamation-triangle"></i>
            </div>

            <h1 class="mb-4">404 - Page Not Found</h1>

            <p class="lead mb-4">
                Oops! The page you're looking for doesn't exist or has been moved.
            </p>

            <p class="text-muted mb-4">
                Please check the URL for mistakes or try one of these helpful links instead:
            </p>

            <div class="d-flex justify-content-center gap-3 mb-4">
                <a href="${pageContext.request.contextPath}/customer-login.jsp" class="btn btn-outline-primary btn-home">
                    <i class="fas fa-sign-in-alt me-2"></i>Customer Login
                </a>
            </div>

            <div class="bank-brand mt-4">
                <i class="fas fa-university me-2"></i>
                <span>SecureBank</span>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
