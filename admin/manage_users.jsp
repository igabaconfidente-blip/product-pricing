<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.pricing.dao.UserDAO" %>
        <%@ page import="com.pricing.model.User" %>
            <%@ page import="java.util.List" %>
                <% User loggedInUser=(User) session.getAttribute("user"); if (loggedInUser==null ||
                    !"admin".equals(loggedInUser.getRole())) { response.sendRedirect(request.getContextPath()
                    + "/login.jsp" ); return; } UserDAO userDAO=new UserDAO(); List<User> users = userDAO.getAllUsers();
                    %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>Manage Users - Product & Pricing System</title>
                        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
                        <link rel="stylesheet"
                            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                    </head>

                    <body class="dashboard-layout">

                        <jsp:include page="/WEB-INF/fragments/admin_sidebar.jsp" />

                        <main class="main-content">
                            <header
                                style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
                                <h1 style="color: var(--accent-color);">Manage Users</h1>
                            </header>

                            <div class="card">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>Full Name</th>
                                            <th>Email</th>
                                            <th>Role</th>
                                            <th>Joined Date</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (User user : users) { %>
                                            <tr>
                                                <td>
                                                    <%= user.getId() %>
                                                </td>
                                                <td>
                                                    <%= user.getFullname() %>
                                                </td>
                                                <td>
                                                    <%= user.getEmail() %>
                                                </td>
                                                <td>
                                                    <span class="badge <%= " admin".equals(user.getRole())
                                                        ? "badge-admin" : "badge-user" %>">
                                                        <%= user.getRole().toUpperCase() %>
                                                    </span>
                                                </td>
                                                <td>
                                                    <%= user.getCreatedAt() !=null ? user.getCreatedAt() : "N/A" %>
                                                </td>
                                            </tr>
                                            <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </main>

                    </body>

                    </html>