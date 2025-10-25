<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 11/07/2025
  Time: 23:33
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Admin | Scheduled Transfers</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .scheduled-transfers-container {
            max-width: 1400px;
            margin: 30px auto;
        }
        .transfers-card {
            border-top: 4px solid #ffc107;
        }
        .transfers-table {
            font-size: 0.9rem;
        }
        .status-badge {
            font-size: 0.85em;
            padding: 0.35em 0.65em;
        }
        .scheduled-badge {
            background-color: #6f42c1;
        }
    </style>
</head>
<body class="bg-light">
<div class="container scheduled-transfers-container">
    <div class="card shadow transfers-card">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <h2 class="mb-0"><i class="fas fa-clock me-2"></i>Scheduled Transfers</h2>
            <div>
                <a href="${pageContext.request.contextPath}/admin/admin-dashboard" class="btn btn-light">
                    <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                </a>
            </div>
        </div>
        <div class="card-body">

            <div class="row mb-4 g-3">
                <form method="get" action="${pageContext.request.contextPath}/admin/view-scheduled-transfers" class="row mb-4 g-3">
                    <div class="col-md-3">
                        <label class="form-label">From Account</label>
                        <input type="text" name="fromAccount" class="form-control" placeholder="Filter by source account..." value="${param.fromAccount}">
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">To Account</label>
                        <input type="text" name="toAccount" class="form-control" placeholder="Filter by destination account..." value="${param.toAccount}">
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">Status</label>
                        <select name="status" class="form-select">
                            <option value="">All Statuses</option>
                            <option value="pending" ${param.status == 'pending' ? 'selected' : ''}>Pending</option>
                            <option value="executed" ${param.status == 'executed' ? 'selected' : ''}>Executed</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">From Date</label>
                        <input type="date" name="fromDate" class="form-control" value="${param.fromDate}">
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <button class="btn btn-primary me-2" type="submit">
                            <i class="fas fa-filter me-2"></i>Filter
                        </button>
                        <button type="button" class="btn btn-outline-secondary" onclick="window.location.href='${pageContext.request.contextPath}/admin/view-scheduled-transfers'">
                            <i class="fas fa-times me-2"></i>Reset
                        </button>
                    </div>
                </form>

            </div>


            <div class="table-responsive">
                <table class="table transfers-table table-hover align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>From Account</th>
                        <th>To Account</th>
                        <th>Amount</th>
                        <th>Scheduled At</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="s" items="${scheduledTransfers}">
                        <tr>
                            <td><strong>${s.fromAccount.accountNumber}</strong></td>
                            <td><strong>${s.toAccount.accountNumber}</strong></td>
                            <td class="fw-bold">Rs.${s.amount}</td>
                            <td>
                                    <span class="badge scheduled-badge text-white">
                                        <i class="fas fa-clock me-1"></i>${s.scheduledAt}
                                    </span>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${s.executed}">
                                            <span class="badge bg-success status-badge">
                                                <i class="fas fa-check-circle me-1"></i>Executed
                                            </span>
                                    </c:when>
                                    <c:otherwise>
                                            <span class="badge bg-warning text-dark status-badge">
                                                <i class="fas fa-hourglass-half me-1"></i>Pending
                                            </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${not s.executed}">
                                    <a href="${pageContext.request.contextPath}/admin/cancel-scheduled-transfer?id=${s.id}"
                                       class="btn btn-sm btn-outline-danger"
                                       onclick="return confirm('Are you sure you want to cancel this scheduled transfer?');">
                                        <i class="fas fa-ban me-1"></i>Cancel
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

