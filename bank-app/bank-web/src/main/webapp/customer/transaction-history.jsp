<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 10/07/2025
  Time: 22:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Transaction History</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .history-container {
            max-width: 1200px;
            margin: 30px auto;
        }
        .transaction-table {
            font-size: 0.9rem;
        }
        .transaction-table th {
            white-space: nowrap;
        }
        .transfer {
            color: #28a745;
        }
        .withdrawal {
            color: #dc3545;
        }
        .schedule {
            color: #b8a817;
        }
        .filter-card {
            margin-bottom: 30px;
        }
    </style>
</head>
<body class="bg-light">
<div class="container history-container">
    <div class="card shadow">
        <div class="card-header bg-white">
            <div class="d-flex justify-content-between align-items-center">
                <h2 class="mb-0"><i class="fas fa-history me-2 text-primary"></i>Transaction History</h2>
                <a href="${pageContext.request.contextPath}/customer/dashboard" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                </a>
            </div>
        </div>



        <div class="card-body">
            <div class="card filter-card shadow-sm">
                <div class="card-body">
                    <form method="get" action="${pageContext.request.contextPath}/customer/transaction-history" class="row g-3">
                        <div class="col-md-3">
                            <label class="form-label">Account</label>
                            <input type="text" class="form-control" name="account" placeholder="Account number..."
                                   value="${param.account}">
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">Type</label>
                            <select class="form-select" name="type">
                                <option value="">All Types</option>
                                <option value="TRANSFER" ${param.type == 'TRANSFER' ? 'selected' : ''}>Transfer</option>
                                <option value="SCHEDULED" ${param.type == 'SCHEDULED' ? 'selected' : ''}>Scheduled</option>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">From Date</label>
                            <input type="date" class="form-control" name="fromDate" value="${param.fromDate}">
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">To Date</label>
                            <input type="date" class="form-control" name="toDate" value="${param.toDate}">
                        </div>
                        <div class="col-12">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-filter me-2"></i>Filter
                            </button>
                            <button type="button" class="btn btn-outline-secondary" onclick="window.location.href='${pageContext.request.contextPath}/customer/transaction-history'">
                                <i class="fas fa-times me-2"></i>Reset
                            </button>
                        </div>
                    </form>

                </div>
            </div>
        </div>


        <div class="card-body">
            <div class="table-responsive">
                <table class="table transaction-table table-hover">
                    <thead class="table-light">
                    <tr>
                        <th>Date & Time</th>
                        <th>From Account</th>
                        <th>To Account</th>
                        <th>Amount</th>
                        <th>Type</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="t" items="${transactions}">
                        <tr>
                            <td>${t.timestamp}</td>
                            <td>${t.account.accountNumber}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty t.targetAccountNo}">
                                        ${t.targetAccountNo}
                                    </c:when>
                                    <c:otherwise>
                                        -
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="fw-bold">
                                <c:choose>
                                    <c:when test="${t.type eq 'TRANSFER'}">
                                        <span class="transfer">Rs.${t.amount}</span>
                                    </c:when>
                                    <c:when test="${t.type eq 'SCHEDULED'}">
                                        <span class="schedule">Rs.${t.amount}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="transfer">Rs.${t.amount}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${t.type eq 'TRANSFER'}">
                                        <span class="badge bg-success">Transfer</span>
                                    </c:when>
                                    <c:when test="${t.type eq 'SCHEDULED'}">
                                        <span class="badge bg-warning">Schedule</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-info">Transfer</span>
                                    </c:otherwise>
                                </c:choose>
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

