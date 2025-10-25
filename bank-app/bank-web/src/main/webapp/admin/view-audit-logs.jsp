<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 12/07/2025
  Time: 18:49
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Admin | Audit Logs</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .audit-container {
            max-width: 1800px;
            margin: 30px auto;
        }

        .audit-card {
            border-top: 4px solid #6c757d;
        }

        .audit-table {
            font-size: 0.85rem;
        }

        .action-badge {
            font-size: 0.8em;
            padding: 0.35em 0.65em;
        }

        .log-details {
            max-width: 400px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .security-critical {
            background-color: rgba(220, 53, 69, 0.1);
        }

        .security-warning {
            background-color: rgba(255, 193, 7, 0.1);
        }
    </style>
</head>
<body class="bg-light">
<div class="container audit-container">
    <div class="card shadow audit-card">
        <div class="card-header bg-dark text-white d-flex justify-content-between align-items-center">
            <h2 class="mb-0"><i class="fas fa-clipboard-list me-2"></i>System Audit Logs</h2>
            <div>
                <a href="${pageContext.request.contextPath}/admin/admin-dashboard" class="btn btn-light">
                    <i class="fas fa-arrow-left me-2"></i>Back to Dashboard
                </a>
            </div>
        </div>
        <div class="card-body">
            <!-- Filters -->
            <div class="row mb-4 g-3">
                <form method="get" action="${pageContext.request.contextPath}/admin/view-audit-logs" class="row mb-4 g-3">
                    <div class="col-md-3">
                        <label class="form-label">Actor</label>
                        <input type="text" name="actor" class="form-control" placeholder="Filter by user..." value="${param.actor}">
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">From Date</label>
                        <input type="datetime-local" name="fromDate" class="form-control" value="${param.fromDate}">
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">To Date</label>
                        <input type="datetime-local" name="toDate" class="form-control" value="${param.toDate}">
                    </div>
                    <div class="col-12 d-flex justify-content-between">
                        <div>
                        <button class="btn btn-primary" type="submit">
                            <i class="fas fa-filter me-2"></i>Apply Filters
                        </button>
                        <button type="button" class="btn btn-outline-secondary" onclick="window.location.href='${pageContext.request.contextPath}/admin/view-audit-logs'">
                            <i class="fas fa-times me-2"></i>Reset
                        </button>
                        </div>
                        <div>
                            <button type="submit" name="export" value="csv" class="btn btn-outline-secondary me-2">
                                <i class="fas fa-file-csv me-2"></i>Export CSV
                            </button>
                            <button type="submit" name="export" value="pdf" class="btn btn-outline-secondary">
                                <i class="fas fa-file-pdf me-2"></i>Export PDF
                            </button>
                        </div>
                    </div>
                </form>

            </div>


            <div class="table-responsive">
                <table class="table audit-table table-hover">
                    <thead class="table-light">
                    <tr>
                        <th width="15%">Timestamp</th>
                        <th width="15%">Actor</th>
                        <th width="25%">Action</th>
                        <th>Details</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="log" items="${logs}">
                        <tr class="${log.actor == 'admin@gmail.com' ? 'security-critical' :
                                       log.actor == 'USER' ? 'security-warning' : ''}">
                            <td>${log.timestamp}</td>
                            <td>
                                <strong>${log.actor}</strong>
                            </td>
                            <td>
                                <span>${log.action}</span>
                            </td>
                            <td class="log-details" title="${log.details}">
                                    ${log.details}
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

