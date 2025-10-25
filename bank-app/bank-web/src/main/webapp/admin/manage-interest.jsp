<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 12/07/2025
  Time: 19:37
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Manage Interest Rates</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .interest-container {
            max-width: 800px;
            margin: 30px auto;
        }
        .interest-card {
            border-top: 4px solid #17a2b8;
        }
        .rate-input {
            max-width: 120px;
        }
        .account-type-badge {
            font-size: 1em;
            padding: 0.5em 0.8em;
        }
    </style>
</head>
<body class="bg-light">
<div class="container interest-container">
    <div class="card shadow interest-card">
        <div class="card-header bg-primary text-white">
            <h2 class="mb-0"><i class="fas fa-percentage me-2"></i>Manage Interest Rates</h2>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>Account Type</th>
                        <th>Current Rate</th>
                        <th>New Rate</th>
                        <th>Action</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="policy" items="${interestPolicies}">
                        <form action="${pageContext.request.contextPath}/admin/update-interest" method="post">
                            <tr>
                                <td>
                                        <span class="badge
                                            ${policy.accountType == 'SAVINGS' ? 'bg-success' : 'bg-primary'}
                                            account-type-badge">
                                                ${policy.accountType}
                                        </span>
                                    <input type="hidden" name="accountType" value="${policy.accountType}" />
                                </td>
                                <td class="fw-bold">
                                    <span class="text-success">${policy.rate}%</span>
                                </td>
                                <td>
                                    <div class="input-group rate-input">
                                        <input type="number" class="form-control" step="0.01" min="0" max="20"
                                               name="rate" value="${policy.rate}" required>
                                        <span class="input-group-text">%</span>
                                    </div>
                                </td>
                                <td>
                                    <button type="submit" class="btn btn-primary btn-sm">
                                        <i class="fas fa-save me-1"></i>Update
                                    </button>
                                </td>
                            </tr>
                        </form>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="mt-4">
                <a href="${pageContext.request.contextPath}/admin/admin-dashboard" class="btn btn-outline-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                </a>
            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
