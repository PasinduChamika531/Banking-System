<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 11/07/2025
  Time: 12:56
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Admin Login</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .admin-login-container {
      max-width: 450px;
      margin: 5% auto;
    }
    .admin-login-card {
      border-left: 4px solid #dc3545;
      border-radius: 0.25rem;
    }
    .admin-login-header {
      background-color: #f8f9fa;
      border-bottom: 1px solid #dee2e6;
      padding: 1rem;
      font-weight: 600;
    }
  </style>
</head>
<body class="bg-light">

<div class="container admin-login-container">
  <div class="card shadow admin-login-card">
    <div class="admin-login-header">
      <h5 class="mb-0 text-center">ADMIN PORTAL</h5>
    </div>
    <div class="card-body p-4">
      <h1 class="h4 mb-4 text-center">Administrator Login</h1>

      <form method="POST" action="${pageContext.request.contextPath}/admin-login">
        <div class="mb-3">
          <label for="adminEmail" class="form-label">Email</label>
          <input type="email" class="form-control" id="adminEmail" name="email" required>
        </div>

        <div class="mb-4">
          <label for="adminPassword" class="form-label">Password</label>
          <input type="password" class="form-control" id="adminPassword" name="password" required>
        </div>

        <div class="d-grid">
          <button type="submit" class="btn btn-danger">Login</button>
        </div>
      </form>
    </div>
  </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>