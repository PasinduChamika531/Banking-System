<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 10/07/2025
  Time: 15:53
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Transfer Money</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .transfer-container {
            max-width: 600px;
            margin: 40px auto;
        }
        .transfer-card {
            border-top: 4px solid #28a745;
        }
        .amount-input {
            position: relative;
        }
        .amount-input:before {
            content: "Rs.";
            position: absolute;
            left: 10px;
            top: 50%;
            transform: translateY(-50%);
            font-weight: bold;
            z-index: 1;
        }
        .amount-input input {
            padding-left: 30px;
        }
    </style>
</head>
<body class="bg-light">
<div class="container transfer-container">
    <div class="card shadow transfer-card">
        <div class="card-header bg-white">
            <h2 class="mb-0"><i class="fas fa-exchange-alt text-success me-2"></i>Transfer Funds</h2>
        </div>
        <div class="card-body">

            <c:if test="${error != null and not empty error}">
                <div class="alert alert-danger mb-4">${error}</div>
            </c:if>


            <c:if test="${message != null and not empty message}">
                <div class="alert alert-success mb-4">${message}</div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/customer/transfer">
                <div class="mb-4">
                    <label for="fromAccount" class="form-label fw-bold">From Account</label>
                    <select class="form-select" name="fromAccount" id="fromAccount" required>
                        <c:forEach var="acc" items="${accounts}">
                            <c:if test="${acc.status eq 'ACTIVE'}">
                                <option value="${acc.id}">
                                        ${acc.accountNumber} -
                                    <c:choose>
                                        <c:when test="${acc.type eq 'SAVINGS'}">
                                            <span class="text-success">${acc.type}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-primary">${acc.type}</span>
                                        </c:otherwise>
                                    </c:choose>
                                    (Balance: Rs.${acc.balance})
                                </option>
                            </c:if>
                        </c:forEach>
                    </select>
                </div>

                <div class="mb-4">
                    <label for="toAccountNumber" class="form-label fw-bold">To Account Number</label>
                    <input type="text" class="form-control" id="toAccountNumber"
                           name="toAccountNumber" placeholder="Enter recipient account number" required>
                    <small class="text-muted">Enter the 10-digit account number</small>
                </div>

                <div class="mb-4 amount-input">
                    <label for="amount" class="form-label fw-bold">Amount</label>
                    <input type="number" class="form-control" id="amount"
                           name="amount" step="0.01" min="1" placeholder="0.00" required>
                </div>

                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-success btn-lg">
                        <i class="fas fa-paper-plane me-2"></i>Transfer Funds
                    </button>
                    <a href="${pageContext.request.contextPath}/customer/dashboard"
                       class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
