<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <div class="sidebar">
        <div class="sidebar-header">
            <h3>Admin Panel</h3>
        </div>
        <ul class="nav-menu">
            <li>
                <a href="${pageContext.request.contextPath}/admin/dashboard.jsp"
                    class="<%= request.getRequestURI().endsWith(" dashboard.jsp") ? "active" : "" %>">
                    <i class="fas fa-home"></i> Dashboard
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/manage_products.jsp"
                    class="<%= request.getRequestURI().endsWith(" manage_products.jsp") ? "active" : "" %>">
                    <i class="fas fa-box"></i> Manage Products
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/manage_users.jsp"
                    class="<%= request.getRequestURI().endsWith(" manage_users.jsp") ? "active" : "" %>">
                    <i class="fas fa-users"></i> Manage Users
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/auth/logout">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </li>
        </ul>
    </div>