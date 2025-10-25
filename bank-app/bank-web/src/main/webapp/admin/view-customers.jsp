<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 11/07/2025
  Time: 21:44
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>All Customers</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .customer-container {
            max-width: 1200px;
            margin: 30px auto;
        }
        .customer-table {
            font-size: 0.9rem;
        }
        .customer-table th {
            white-space: nowrap;
        }
        .action-btns {
            min-width: 120px;
        }
    </style>
</head>
<body class="bg-light">
<div class="container customer-container">
    <div class="card shadow">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <h2 class="mb-0"><i class="fas fa-users me-2"></i>Customer List</h2>
            <a href="${pageContext.request.contextPath}/admin/admin-dashboard" class="btn btn-light">
                <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
            </a>
        </div>
        <div class="card-body">

            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="input-group">
                        <form method="get" action="${pageContext.request.contextPath}/admin/customers" class="input-group">
                            <span class="input-group-text"><i class="fas fa-search"></i></span>
                            <input type="text" class="form-control" name="query" placeholder="Search customers..."
                                   value="${param.query}">
                            <button class="btn btn-outline-secondary" type="submit">Search</button>
                        </form>

                    </div>
                </div>
            </div>


            <div class="table-responsive">
                <table class="table customer-table table-hover table-striped">
                    <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="customer" items="${customers}">
                        <tr>
                            <td>${customer.id}</td>
                            <td>${customer.name}</td>
                            <td><a href="mailto:${customer.email}">${customer.email}</a></td>
                            <td>
                                <c:if test="${not empty customer.phoneNumber}">
                                    <a href="tel:${customer.phoneNumber}">${customer.phoneNumber}</a>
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
