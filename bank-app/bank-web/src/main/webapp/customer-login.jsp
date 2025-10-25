<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 10/07/2025
  Time: 12:11
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Customer Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .login-container {
            max-width: 400px;
            margin: 50px auto;
            padding: 20px;
        }
        .login-title {
            margin-bottom: 30px;
            text-align: center;
            color: #2c3e50;
        }
        .btn-login {
            background-color: #2c3e50;
            border: none;
            padding: 10px;
        }
    </style>
</head>
<body class="bg-light">

<div class="container login-container">
    <div class="card shadow-sm">
        <div class="card-body p-4">
            <h2 class="login-title">Customer Login</h2>

            <form method="post" action="login">
                <div class="mb-3">
                    <label for="email" class="form-label">Email</label>
                    <input type="email" class="form-control" id="email" name="email" required>
                </div>

                <div class="mb-4">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                </div>

                <div class="d-grid mb-3">
                    <button type="submit" class="btn btn-login btn-primary">Login</button>
                </div>

                <div class="text-center">
                    <a href="customer-register.jsp" class="text-decoration-none">Create new account</a>
                </div>
            </form>

            <c:if test="${error != null and not empty error}">
                <div class="alert alert-danger mt-4 mb-0">${error}</div>
            </c:if>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

