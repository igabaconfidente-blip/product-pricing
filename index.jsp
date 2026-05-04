<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.pricing.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user !=null) { if ("admin".equals(user.getRole())) {
            response.sendRedirect("admin/dashboard.jsp"); } else { response.sendRedirect("user/dashboard.jsp"); } }
            else { response.sendRedirect("login.jsp"); } %>