<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 13/07/2025
  Time: 23:02
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Server Error | Bank Application</title>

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
            max-width: 700px;
        }
        .error-icon {
            font-size: 5rem;
            color: #dc3545;
            margin-bottom: 1.5rem;
        }
        .bank-brand {
            color: #2c3e50;
            font-weight: 700;
        }
        .btn-home {
            padding: 10px 25px;
            border-radius: 30px;
        }
        .technical-details {
            background-color: #f8f9fa;
            border-radius: 5px;
            padding: 15px;
            margin-top: 20px;
            font-family: monospace;
            font-size: 0.85rem;
        }
    </style>
</head>
<body>
<div class="error-container">
    <div class="card shadow error-card">
        <div class="card-body p-5">
            <div class="text-center">
                <div class="error-icon">
                    <i class="fas fa-server"></i>
                </div>

                <h1 class="mb-3">500 - Internal Server Error</h1>

                <p class="lead mb-4">
                    We're sorry, but something went wrong on our end!
                </p>
            </div>

            <div class="alert alert-warning mb-4">
                <i class="fas fa-exclamation-circle me-2"></i>
                Our technical team has been notified and is working to resolve the issue.
            </div>

            <div class="d-flex justify-content-center gap-3 mb-4">
                <a href="${pageContext.request.contextPath}/customer-login.jsp" class="btn btn-primary btn-home">
                    <i class="fas fa-home me-2"></i>Return Login page
                </a>
                <a href="javascript:location.reload()" class="btn btn-outline-primary btn-home">
                    <i class="fas fa-sync-alt me-2"></i>Try Again
                </a>
                <a href="mailto:bank@j2eebank.com" class="btn btn-outline-danger btn-home">
                    <i class="fas fa-envelope me-2"></i>Contact Support
                </a>
            </div>


            <c:if test="${not empty pageContext.exception}">
                <details class="technical-details mt-4">
                    <summary>Technical Details</summary>
                    <div class="mt-2">
                        <p><strong>Error:</strong> ${pageContext.exception}</p>
                        <c:forEach var="trace" items="${pageContext.exception.stackTrace}">
                            ${trace}<br>
                        </c:forEach>
                    </div>
                </details>
            </c:if>

            <div class="text-center bank-brand mt-4">
                <i class="fas fa-university me-2"></i>
                <span>SecureBank</span>
            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
