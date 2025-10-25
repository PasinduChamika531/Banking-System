<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 11/07/2025
  Time: 23:00
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Admin | All Transactions</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .transactions-container {
            max-width: 1800px;
            margin: 30px auto;
        }
        .transactions-card {
            border-top: 4px solid #17a2b8;
        }
        .transactions-table {
            font-size: 0.85rem;
        }
        .transaction-type {
            font-weight: 500;
            white-space: nowrap;
        }
        .transaction-positive {
            color: #28a745;
        }
        .transaction-negative {
            color: #dc3545;
        }
        .transaction-neutral {
            color: #6c757d;
        }
        .description-col {
            max-width: 250px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
    </style>
</head>
<body class="bg-light">
<div class="container transactions-container">
    <div class="card shadow transactions-card">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <h2 class="mb-0"><i class="fas fa-exchange-alt me-2"></i>Transaction History</h2>
            <div>
                <a href="${pageContext.request.contextPath}/admin/admin-dashboard" class="btn btn-light">
                    <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                </a>
            </div>
        </div>
        <div class="card-body">

            <div class="row mb-4 g-3">
                <form method="get" action="${pageContext.request.contextPath}/admin/view-transactions" class="row mb-4 g-3">
                    <div class="col-md-3">
                        <label class="form-label">Account Number</label>
                        <input type="text" name="account" class="form-control" value="${param.account}" placeholder="Filter by account...">
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">Type</label>
                        <select name="type" class="form-select">
                            <option value="">All Types</option>
                            <option value="TRANSFER" ${param.type == 'TRANSFER' ? 'selected' : ''}>Transfer</option>
                            <option value="SCHEDULED" ${param.type == 'SCHEDULED' ? 'selected' : ''}>Scheduled</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">From Date</label>
                        <input type="date" name="fromDate" class="form-control" value="${param.fromDate}">
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">To Date</label>
                        <input type="date" name="toDate" class="form-control" value="${param.toDate}">
                    </div>
                    <div class="col-md-3 d-flex align-items-end">
                        <button type="submit" class="btn btn-primary me-2">
                            <i class="fas fa-filter me-2"></i>Filter
                        </button>
                        <button type="button" class="btn btn-outline-secondary" onclick="window.location.href='${pageContext.request.contextPath}/admin/view-transactions'">
                            <i class="fas fa-times me-2"></i>Reset
                        </button>
                    </div>
                </form>

            </div>


            <div class="table-responsive">
                <table class="table transactions-table table-hover">
                    <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>From Account</th>
                        <th>To Account</th>
                        <th>Amount</th>
                        <th>Type</th>
                        <th>Description</th>
                        <th>Date</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="t" items="${transactions}">
                        <tr>
                            <td>${t.id}</td>
                            <td><strong>${t.account.accountNumber}</strong></td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty t.targetAccountNo}">
                                        <strong>${t.targetAccountNo}</strong>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-muted">N/A</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="fw-bold">
                                <c:choose>
                                    <c:when test="${t.type == 'TRANSFER'}">
                                        <span class="transaction-positive">Rs.${t.amount}</span>
                                    </c:when>
                                    <c:when test="${t.type == 'SCHEDULED'}">
                                        <span class="transaction-negative">Rs.${t.amount}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="transaction-neutral">Rs.${t.amount}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                    <span class="badge
                                        ${t.type == 'TRANSFER' ? 'bg-success' :
                                          t.type == 'SCHEDULED' ? 'bg-danger' : 'bg-info'}
                                        transaction-type">
                                            ${t.type}
                                    </span>
                            </td>
                            <td class="description-col" title="${t.description}">
                                    ${t.description}
                            </td>
                            <td>${t.timestamp}</td>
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

