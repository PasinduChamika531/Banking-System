<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 10/07/2025
  Time: 14:33
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Register New Account</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .account-registration-container {
            max-width: 500px;
            margin: 40px auto;
        }
        .account-type-card {
            cursor: pointer;
            transition: all 0.3s;
            margin-bottom: 15px;
        }
        .account-type-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .account-type-card.selected {
            border: 2px solid #0d6efd;
            background-color: #f8f9fa;
        }
    </style>
</head>
<body class="bg-light">
<div class="container account-registration-container">
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h2 class="mb-0"><i class="fas fa-plus-circle me-2"></i>Register New Account</h2>
        </div>
        <div class="card-body">

            <c:if test="${error != null and not empty error}">
                <div class="alert alert-danger mb-4">${error}</div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/customer/register-account">
                <h5 class="mb-3">Select Account Type:</h5>

                <div class="mb-4">
                    <div class="row">
                        <c:forEach var="type" items="${accountTypes}">
                            <div class="col-md-6 mb-3">
                                <div class="card account-type-card p-3"
                                     onclick="document.getElementById('accountType-${type}').checked = true;
                                             document.querySelectorAll('.account-type-card').forEach(card => card.classList.remove('selected'));
                                             this.classList.add('selected');">
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio"
                                               name="accountType" id="accountType-${type}"
                                               value="${type}" required
                                               <c:if test="${type eq accountTypes[0]}">checked</c:if>>
                                        <label class="form-check-label fw-bold" for="accountType-${type}">
                                            <c:choose>
                                                <c:when test="${type eq 'SAVINGS'}">
                                                    <i class="fas fa-piggy-bank text-success me-2"></i>
                                                </c:when>
                                                <c:when test="${type eq 'CHECKING'}">
                                                    <i class="fas fa-money-check-alt text-primary me-2"></i>
                                                </c:when>
                                                <c:otherwise>
                                                    <i class="fas fa-wallet text-info me-2"></i>
                                                </c:otherwise>
                                            </c:choose>
                                                ${type} Account
                                        </label>
                                    </div>
                                    <small class="text-muted mt-2">
                                        <c:choose>
                                            <c:when test="${type eq 'SAVINGS'}">
                                                Earn interest on your balance
                                            </c:when>
                                            <c:when test="${type eq 'CHECKING'}">
                                                Daily transactions with debit card
                                            </c:when>
                                            <c:otherwise>
                                                General purpose account
                                            </c:otherwise>
                                        </c:choose>
                                    </small>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>

                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-primary btn-lg">
                        <i class="fas fa-user-plus me-2"></i>Register Account
                    </button>
                    <a href="${pageContext.request.contextPath}/customer/dashboard"
                       class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>

    document.addEventListener('DOMContentLoaded', function() {
        const checkedInput = document.querySelector('input[name="accountType"]:checked');
        if (checkedInput) {
            const card = checkedInput.closest('.account-type-card');
            if (card) card.classList.add('selected');
        }
    });
</script>
</body>
</html>

