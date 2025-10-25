<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 11/07/2025
  Time: 13:21
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .dashboard-container {
            margin: 30px auto;
        }
        .summary-card {
            transition: transform 0.3s;
            border-left: 4px solid;
        }
        .summary-card:hover {
            transform: translateY(-5px);
        }
        .summary-card-1 { border-color: #0d6efd; }
        .summary-card-2 { border-color: #198754; }
        .summary-card-3 { border-color: #fd7e14; }
        .summary-card-4 { border-color: #6f42c1; }
        .summary-card-5 { border-color: #20c997; }
        .nav-card {
            height: 100%;
        }
        .nav-link-item {
            padding: 12px 15px;
            border-left: 3px solid transparent;
            transition: all 0.3s;
        }
        .nav-link-item:hover {
            background-color: #f8f9fa;
            border-left: 3px solid #0d6efd;
        }
    </style>
</head>
<body>
<div class="container-fluid dashboard-container">

    <div class="d-flex justify-content-between align-items-center mb-5">
        <h1 class="display-4"><i class="fas fa-user-shield text-primary me-2"></i>Admin Dashboard</h1>
        <a href="${pageContext.request.contextPath}/admin/admin-logout" class="btn btn-outline-danger">
            <i class="fas fa-sign-out-alt me-2"></i>Logout
        </a>
    </div>


    <h2 class="mb-4"><i class="fas fa-chart-bar me-2 text-muted"></i>Overview</h2>
    <div class="row mb-5">
        <div class="col-md-2 col-6 mb-4">
            <div class="card summary-card summary-card-1 h-100">
                <div class="card-body">
                    <h5 class="card-title text-muted">Customers</h5>
                    <h2 class="text-primary">${totalCustomers}</h2>
                </div>
            </div>
        </div>
        <div class="col-md-2 col-6 mb-4">
            <div class="card summary-card summary-card-2 h-100">
                <div class="card-body">
                    <h5 class="card-title text-muted">Accounts</h5>
                    <h2 class="text-success">${totalAccounts}</h2>
                </div>
            </div>
        </div>
        <div class="col-md-2 col-6 mb-4">
            <div class="card summary-card summary-card-3 h-100">
                <div class="card-body">
                    <h5 class="card-title text-muted">Total Balance</h5>
                    <h2 class="text-warning">Rs.${totalBalance}</h2>
                </div>
            </div>
        </div>
        <div class="col-md-2 col-6 mb-4">
            <div class="card summary-card summary-card-4 h-100">
                <div class="card-body">
                    <h5 class="card-title text-muted">Transactions</h5>
                    <h2 class="text-info">${totalTransactions}</h2>
                </div>
            </div>
        </div>
        <div class="col-md-2 col-6 mb-4">
            <div class="card summary-card summary-card-5 h-100">
                <div class="card-body">
                    <h5 class="card-title text-muted">Scheduled Transfers</h5>
                    <h2 class="text-success">${totalScheduledTransfers}</h2>
                </div>
            </div>
        </div>
    </div>


    <div class="row">

        <div class="col-md-6 col-lg-3 mb-4">
            <div class="card nav-card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h3 class="h5 mb-0"><i class="fas fa-users me-2"></i>Customer Management</h3>
                </div>
                <div class="list-group list-group-flush">
                    <a href="${pageContext.request.contextPath}/admin/customers"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-list me-2 text-primary"></i>View All Customers
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/view-accounts"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-wallet me-2 text-primary"></i>View All Accounts
                    </a>
                </div>
            </div>
        </div>


        <div class="col-md-6 col-lg-3 mb-4">
            <div class="card nav-card shadow-sm">
                <div class="card-header bg-success text-white">
                    <h3 class="h5 mb-0"><i class="fas fa-percentage me-2"></i>Interest & Balance</h3>
                </div>
                <div class="list-group list-group-flush">
                    <a href="${pageContext.request.contextPath}/admin/manage-interest"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-chart-line me-2 text-success"></i>Manage Interest Rates
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/view-daily-balances"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-balance-scale me-2 text-success"></i>View Daily Balances
                    </a>
                </div>
            </div>
        </div>


        <div class="col-md-6 col-lg-3 mb-4">
            <div class="card nav-card shadow-sm">
                <div class="card-header bg-warning text-dark">
                    <h3 class="h5 mb-0"><i class="fas fa-exchange-alt me-2"></i>Transactions</h3>
                </div>
                <div class="list-group list-group-flush">
                    <a href="${pageContext.request.contextPath}/admin/view-transactions"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-list-ol me-2 text-warning"></i>View All Transactions
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/view-scheduled-transfers"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-clock me-2 text-warning"></i>View Scheduled Transfers
                    </a>
                </div>
            </div>
        </div>


        <div class="col-md-6 col-lg-3 mb-4">
            <div class="card nav-card shadow-sm">
                <div class="card-header bg-info text-white">
                    <h3 class="h5 mb-0"><i class="fas fa-clipboard-list me-2"></i>Audit Logs</h3>
                </div>
                <div class="list-group list-group-flush">
                    <a href="${pageContext.request.contextPath}/admin/view-audit-logs"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-file-alt me-2 text-info"></i>View Logs
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
