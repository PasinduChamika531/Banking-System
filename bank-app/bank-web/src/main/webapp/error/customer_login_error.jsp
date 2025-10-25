<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 15/07/2025
  Time: 13:31
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Login Error</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .error-container {
            max-width: 600px;
            margin: 100px auto;
            text-align: center;
        }
        .error-card {
            border-top: 4px solid #0a7fe3;
        }
    </style>
</head>
<body class="bg-light">
<div class="container error-container">
    <div class="card shadow error-card">
        <div class="card-header bg-white">
            <h2 class="mb-0 text-danger"><i class="fas fa-exclamation-triangle me-2"></i>Login Error</h2>
        </div>
        <div class="card-body py-5">
            <div class="mb-4">
                <i class="fas fa-lock fa-4x text-danger mb-3"></i>
                <h3 class="text-danger">${requestScope['jakarta.servlet.error.message']}</h3>
            </div>

            <div class="d-grid gap-2 col-md-6 mx-auto">
                <a href="${pageContext.request.contextPath}/customer-login.jsp" class="btn btn-danger">
                    <i class="fas fa-arrow-left me-2"></i>Back to Customer Login
                </a>
            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>