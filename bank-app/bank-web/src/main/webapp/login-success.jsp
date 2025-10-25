<%--
  Created by IntelliJ IDEA.
  User: Pasindu
  Date: 10/07/2025
  Time: 12:12
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="lk.jiat.app.core.entity.Customer" %>
<%@ page session="true" %>

<%
    Customer customer = (Customer) session.getAttribute("customer");
    if (customer == null) {
        response.sendRedirect("customer-login.jsp");
        return;
    }
%>

<html>
<head>
    <title>Welcome</title>
</head>
<body>
<h2>Welcome, <%= customer.getName() %>!</h2>
<p>Your email: <%= customer.getEmail() %></p>
</body>
</html>
