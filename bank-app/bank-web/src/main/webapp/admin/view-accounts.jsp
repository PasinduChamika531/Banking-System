<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 11/07/2025
  Time: 22:04
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Admin | View Accounts</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .accounts-container {
            max-width: 1400px;
            margin: 30px auto;
        }
        .account-table {
            font-size: 0.9rem;
        }
        .account-table th {
            white-space: nowrap;
        }
        .status-select {
            width: 120px;
            cursor: pointer;
        }
        .badge-account-type {
            font-size: 0.85em;
            padding: 0.35em 0.65em;
        }
    </style>
</head>
<body class="bg-light">
<div class="container accounts-container">
    <div class="card shadow">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <h2 class="mb-0"><i class="fas fa-wallet me-2"></i>All Accounts</h2>
            <a href="${pageContext.request.contextPath}/admin/admin-dashboard" class="btn btn-light">
                <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
            </a>
        </div>
        <div class="card-body">

            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="input-group">
                        <form method="get" action="${pageContext.request.contextPath}/admin/view-accounts" class="input-group">
                            <span class="input-group-text"><i class="fas fa-search"></i></span>
                            <input type="text" class="form-control" name="query" placeholder="Search accounts..." value="${param.query}">
                            <button class="btn btn-outline-secondary" type="submit">Search</button>
                        </form>
                    </div>
                </div>
                <div class="col-md-6 text-end">
                    <div class="btn-group">
                        <button class="btn btn-outline-secondary dropdown-toggle" type="button"
                                data-bs-toggle="dropdown" aria-expanded="false">
                            <i class="fas fa-filter me-2"></i>Filter
                        </button>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="#">All Accounts</a></li>
                            <li><a class="dropdown-item" href="#">Active Only</a></li>
                            <li><a class="dropdown-item" href="#">Frozen</a></li>
                            <li><a class="dropdown-item" href="#">Closed</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="#">Savings Accounts</a></li>
                            <li><a class="dropdown-item" href="#">Checking Accounts</a></li>
                        </ul>
                    </div>
                </div>
            </div>


            <div class="table-responsive">
                <table class="table account-table table-hover align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>Account No</th>
                        <th>Customer</th>
                        <th>Type</th>
                        <th>Balance</th>
                        <th>Created Date</th>
                        <th>Status</th>
                        <th>Change Status</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="acc" items="${accounts}">
                        <tr>
                            <td><strong>${acc.accountNumber}</strong></td>
                            <td>${acc.customer.name}</td>
                            <td>
                                    <span class="badge
                                        ${acc.type == 'SAVINGS' ? 'bg-success' : 'bg-primary'}
                                        badge-account-type">
                                            ${acc.type}
                                    </span>
                            </td>
                            <td class="fw-bold">Rs.${acc.balance}</td>
                            <td>${acc.createdAt}</td>
                            <td>
                                    <span class="badge
                                        ${acc.status == 'ACTIVE' ? 'bg-success' :
                                          acc.status == 'FROZEN' ? 'bg-warning text-dark' : 'bg-secondary'}">
                                            ${acc.status}
                                    </span>
                            </td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/admin/change-account-status"
                                      class="status-form">
                                    <input type="hidden" name="accountId" value="${acc.id}" />
                                    <select name="status" class="form-select form-select-sm status-select"
                                            onchange="this.form.submit()">
                                        <c:forEach var="s" items="${['ACTIVE','FROZEN','CLOSED']}">
                                            <option value="${s}" ${s == acc.status ? 'selected' : ''}>
                                                    ${s}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </form>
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
