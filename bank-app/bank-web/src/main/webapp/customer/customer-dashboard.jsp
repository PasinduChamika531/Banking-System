<%@ page import="lk.jiat.app.core.entity.Customer" %><%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 10/07/2025
  Time: 14:01
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Customer Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .dashboard-container {
            margin-top: 20px;
        }
        .welcome-header {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 30px;
        }
        .account-card {
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }
        .account-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }
        .nav-card {
            height: 100%;
        }
        .nav-link-item {
            padding: 15px;
            border-left: 4px solid transparent;
            transition: all 0.3s;
        }
        .nav-link-item:hover {
            background-color: #f8f9fa;
            border-left: 4px solid #0d6efd;
        }
    </style>
</head>
<body>
<%
    Customer customer = (Customer) session.getAttribute("customer");
    if (customer == null) {
        response.sendRedirect(request.getContextPath()+"/customer-login.jsp");
        return;
    }
%>

<div class="container dashboard-container">

    <div class="welcome-header mb-4">
        <h2><i class="fas fa-user-circle me-2"></i>Welcome, <%= customer.getName() %>!</h2>
        <p class="text-muted">Last login: <%= new java.util.Date() %></p>
    </div>

    <div class="row">

        <div class="col-lg-8">

            <div class="card mb-4">
                <div class="card-header bg-primary text-white">
                    <h3 class="mb-0"><i class="fas fa-wallet me-2"></i>Your Accounts</h3>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${empty accounts}">
                            <div class="alert alert-info">
                                You have no accounts yet.
                            </div>
                            <a href="${pageContext.request.contextPath}/customer/register-account"
                               class="btn btn-primary">
                                <i class="fas fa-plus me-2"></i>Open New Account
                            </a>
                        </c:when>
                        <c:otherwise>
                            <div class="table-responsive">
                                <table class="table table-striped table-hover">
                                    <thead class="table-light">
                                    <tr>
                                        <th>Account No</th>
                                        <th>Type</th>
                                        <th>Status</th>
                                        <th>Balance</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <c:forEach var="account" items="${accounts}">
                                        <tr>
                                            <td><strong>${account.accountNumber}</strong></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${account.type eq 'SAVINGS'}">
                                                        <span class="badge bg-success">Savings</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-primary">${account.type}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${account.status eq 'ACTIVE'}">
                                                        <span class="badge bg-success">Active</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-warning text-dark">${account.status}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="fw-bold">Rs.${account.balance}</td>
                                        </tr>
                                    </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>


        <div class="col-lg-4">
            <div class="card nav-card">
                <div class="card-header bg-light">
                    <h4 class="mb-0">Quick Actions</h4>
                </div>
                <div class="list-group list-group-flush">
                    <a href="${pageContext.request.contextPath}/customer/register-account"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-plus-circle me-2 text-primary"></i>Register New Account
                    </a>
                    <a href="${pageContext.request.contextPath}/customer/transfer"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-exchange-alt me-2 text-success"></i>Transfer Money
                    </a>
                    <a href="${pageContext.request.contextPath}/customer/schedule-transfer"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-calendar-alt me-2 text-info"></i>Schedule Transfer
                    </a>
                    <a href="${pageContext.request.contextPath}/customer/transaction-history"
                       class="list-group-item list-group-item-action nav-link-item">
                        <i class="fas fa-history me-2 text-warning"></i>Transaction History
                    </a>
                    <a href="${pageContext.request.contextPath}/customer/logout"
                       class="list-group-item list-group-item-action nav-link-item text-danger">
                        <i class="fas fa-sign-out-alt me-2"></i>Logout
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
