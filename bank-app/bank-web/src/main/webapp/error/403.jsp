<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 15/07/2025
  Time: 13:37
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Access Denied | Bank Application</title>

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
            border-top: 4px solid #ffc107;
            max-width: 600px;
            text-align: center;
        }
        .error-icon {
            font-size: 5rem;
            color: #ffc107;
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
        .access-denied {
            background-color: rgba(220, 53, 69, 0.05);
            border-left: 4px solid #dc3545;
            padding: 15px;
            margin: 20px 0;
            text-align: left;
        }
    </style>
</head>
<body>
<div class="error-container">
    <div class="card shadow error-card">
        <div class="card-body p-5">
            <div class="error-icon">
                <i class="fas fa-lock"></i>
            </div>

            <h1 class="mb-3">403 - Access Denied</h1>

            <div class="access-denied">
                <h5 class="mb-2"><i class="fas fa-ban text-danger me-2"></i>Unauthorized Access Attempt</h5>
                <p class="mb-0">You don't have permission to access this resource.</p>
            </div>

            <p class="text-muted mb-4">
                <c:choose>
                    <c:when test="${not empty pageContext.request.userPrincipal}">
                        <i class="fas fa-user me-1"></i> Logged in as: <strong>${pageContext.request.userPrincipal.name}</strong>
                    </c:when>
                    <c:otherwise>
                        <i class="fas fa-user-slash me-1"></i> You are not currently logged in
                    </c:otherwise>
                </c:choose>
            </p>

            <div class="d-flex justify-content-center gap-3 mb-4">
                <c:choose>
                    <c:when test="${not empty pageContext.request.userPrincipal}">
                        <c:choose>

                            <c:when test="${pageContext.request.userPrincipal.name == 'admin@gmail.com'}">
                                <a href="${pageContext.request.contextPath}/admin/admin-logout" class="btn btn-outline-warning btn-home">
                                    <i class="fas fa-sign-out-alt me-2"></i>Admin Logout
                                </a>
                            </c:when>
                            <c:otherwise>
                                <a href="${pageContext.request.contextPath}/customer/logout" class="btn btn-outline-warning btn-home">
                                    <i class="fas fa-sign-out-alt me-2"></i>Logout
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/customer-login.jsp" class="btn btn-outline-primary btn-home">
                            <i class="fas fa-sign-in-alt me-2"></i>Customer Login
                        </a>
                        <a href="${pageContext.request.contextPath}/admin-login.jsp" class="btn btn-outline-secondary btn-home">
                            <i class="fas fa-user-shield me-2"></i>Admin Login
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="alert alert-warning mt-3">
                <i class="fas fa-info-circle me-2"></i>
                This attempt has been logged for security purposes.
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
