<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 12/07/2025
  Time: 22:48
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>View Daily Balances</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <style>
    .balances-container {
      max-width: 1400px;
      margin: 30px auto;
    }
    .balances-card {
      border-top: 4px solid #6f42c1;
    }
    .balances-table {
      font-size: 0.9rem;
    }
    .balance-change {
      font-weight: bold;
    }
    .balance-up {
      color: #28a745;
    }
    .balance-down {
      color: #dc3545;
    }
    .date-filter {
      max-width: 300px;
    }
  </style>
</head>
<body class="bg-light">
<div class="container balances-container">
  <div class="card shadow balances-card">
    <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
      <h2 class="mb-0"><i class="fas fa-chart-line me-2"></i>Daily Account Balances</h2>
      <a href="${pageContext.request.contextPath}/admin/admin-dashboard" class="btn btn-light">
        <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
      </a>
    </div>
    <div class="card-body">

      <div class="row mb-4">
        <div class="col-md-6">
          <form method="get" action="${pageContext.request.contextPath}/admin/view-daily-balances" class="row g-3">
            <div class="col-md-5">
              <label class="form-label">From Date</label>
              <input type="date" name="fromDate" class="form-control" value="${param.fromDate}">
            </div>
            <div class="col-md-5">
              <label class="form-label">To Date</label>
              <input type="date" name="toDate" class="form-control" value="${param.toDate}">
            </div>
            <div class="col-md-2 d-flex align-items-end">
              <button type="submit" class="btn btn-primary">Filter</button>
            </div>
          </form>

        </div>
        <div class="col-md-6 text-end">
          <div class="btn-group">
            <button type="button" class="btn btn-outline-secondary">
              <i class="fas fa-download me-2"></i>Export
            </button>
            <button type="button" class="btn btn-outline-secondary">
              <i class="fas fa-print me-2"></i>Print
            </button>
          </div>
        </div>
      </div>


      <div class="table-responsive">
        <table class="table balances-table table-hover">
          <thead class="table-light">
          <tr>
            <th>Account Number</th>
            <th>Customer Name</th>
            <th>Account Type</th>
            <th>Balance</th>
            <th>Date</th>
          </tr>
          </thead>
          <tbody>
          <c:forEach var="b" items="${dailyBalances}">
            <tr>
              <td><strong>${b.account.accountNumber}</strong></td>
              <td>${b.account.customer.name}</td>
              <td>
                                    <span class="badge ${b.account.type == 'SAVINGS' ? 'bg-success' : 'bg-primary'}">
                                        ${b.account.type}
                                    </span>
              </td>
              <td class="fw-bold">Rs.${b.balance}</td>
              <td>${b.date}</td>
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
