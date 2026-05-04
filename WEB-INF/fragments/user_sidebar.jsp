<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <div class="sidebar">
        <div class="sidebar-header">
            <h3>User Panel</h3>
        </div>
        <ul class="nav-menu">
            <li>
                <a href="${pageContext.request.contextPath}/user/dashboard.jsp"
                    class="<%= request.getRequestURI().endsWith(" dashboard.jsp") ? "active" : "" %>">
                    <i class="fas fa-home"></i> Dashboard
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/user/dashboard.jsp"
                    class="<%= request.getRequestURI().contains(" dashboard.jsp") ? "active" : "" %>">
                    <i class="fas fa-search"></i> Search Products
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/auth/logout">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </li>
        </ul>
    </div>