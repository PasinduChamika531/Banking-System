<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 10/07/2025
  Time: 21:24
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Schedule Transfer</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .schedule-container {
            max-width: 800px;
            margin: 30px auto;
        }
        .transfer-form-card {
            border-top: 4px solid #ffc107;
        }
        .scheduled-list {
            margin-top: 40px;
        }
        .status-badge {
            font-size: 0.85em;
        }
        .datetime-input {
            position: relative;
        }
        .datetime-input:before {
            content: "\f073";
            font-family: "Font Awesome 6 Free";
            font-weight: 900;
            position: absolute;
            left: 10px;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
            z-index: 1;
        }
        .datetime-input input {
            padding-left: 35px;
        }
    </style>
</head>
<body class="bg-light">
<div class="container schedule-container">

    <div class="card shadow transfer-form-card mb-5">
        <div class="card-header bg-white">
            <h2 class="mb-0"><i class="fas fa-clock text-warning me-2"></i>Schedule Fund Transfer</h2>
        </div>
        <div class="card-body">

            <c:if test="${error != null and not empty error}">
                <div class="alert alert-danger mb-4">${error}</div>
            </c:if>


            <c:if test="${success != null and not empty success}">
                <div class="alert alert-success mb-4">${success}</div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/customer/schedule-transfer">
                <div class="row mb-4">
                    <div class="col-md-6">
                        <label class="form-label fw-bold">From Account</label>
                        <select class="form-select" name="fromAccountId" id="fromAccountId" required>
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

                    <div class="col-md-6">
                        <label class="form-label fw-bold">To Account Number</label>
                        <input type="text" class="form-control" name="toAccountNumber"
                               placeholder="Enter recipient account number" required>
                    </div>
                </div>

                <div class="row mb-4">
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Amount</label>
                        <div class="input-group">
                            <span class="input-group-text">Rs.</span>
                            <input type="number" class="form-control" step="0.01" min="0.01"
                                   name="amount" placeholder="0.00" required>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-bold">Schedule Time</label>
                        <div class="datetime-input">
                            <input type="datetime-local" class="form-control" name="scheduledAt" required>
                        </div>
                    </div>
                </div>

                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-warning btn-lg">
                        <i class="fas fa-calendar-check me-2"></i>Schedule Transfer
                    </button>
                    <a href="${pageContext.request.contextPath}/customer/dashboard"
                       class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Back
                    </a>
                </div>
            </form>
        </div>
    </div>


    <div class="card shadow scheduled-list">
        <div class="card-header bg-white">
            <h3 class="mb-0"><i class="fas fa-list-check me-2"></i>Scheduled Transfers</h3>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>From Account</th>
                        <th>To Account</th>
                        <th>Amount</th>
                        <th>Scheduled At</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="s" items="${scheduledTransfers}">
                        <tr>
                            <td>${s.fromAccount.accountNumber}</td>
                            <td>${s.toAccount.accountNumber}</td>
                            <td class="fw-bold">Rs.${s.amount}</td>
                            <td>${s.scheduledAt}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${s.executed}">
                                        <span class="badge bg-success status-badge">Executed</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-warning text-dark status-badge">Pending</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${not s.executed}">
                                    <a href="${pageContext.request.contextPath}/customer/cancel-transfer?id=${s.id}"
                                       class="btn btn-sm btn-outline-danger"
                                       onclick="return confirm('Are you sure you want to cancel this scheduled transfer?');">
                                        <i class="fas fa-times me-1"></i>Cancel
                                    </a>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

