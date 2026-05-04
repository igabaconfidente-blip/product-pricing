<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.pricing.dao.ProductDAO" %>
        <%@ page import="com.pricing.model.Product" %>
            <%@ page import="com.pricing.model.User" %>

                <% User loggedInUser=(User) session.getAttribute("user"); if (loggedInUser==null ||
                    (!"user".equals(loggedInUser.getRole()) && !"admin".equals(loggedInUser.getRole()))) {
                    response.sendRedirect(request.getContextPath() + "/login.jsp" ); return; } String
                    idStr=request.getParameter("id"); if (idStr==null || idStr.isEmpty()) {
                    response.sendRedirect("dashboard.jsp"); return; } int productId=Integer.parseInt(idStr); ProductDAO
                    productDAO=new ProductDAO(); Product product=productDAO.getProductById(productId); if
                    (product==null) { response.sendRedirect("dashboard.jsp"); return; } %>

                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>
                            <%= product.getName() %> - Product Details
                        </title>
                        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
                        <link rel="stylesheet"
                            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                    </head>

                    <body class="dashboard-layout">

                        <jsp:include page="/WEB-INF/fragments/user_sidebar.jsp" />

                        <main class="main-content">
                            <div style="display: flex; align-items: center; gap: 15px; margin-bottom: 30px;">
                                <a href="dashboard.jsp" style="color: var(--accent-color); text-decoration: none;">
                                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                                </a>
                            </div>

                            <% String gridCols=(product.getImageUrl() !=null && !product.getImageUrl().isEmpty())
                                ? "1fr 1.5fr" : "1fr" ; %>
                                <div class="card"
                                    style="max-width: 900px; display: grid; grid-template-columns: <%= gridCols %>; gap: 30px; padding: 30px;">
                                    <% if (product.getImageUrl() !=null && !product.getImageUrl().isEmpty()) { %>
                                        <div
                                            style="width: 100%; height: 400px; border-radius: 8px; overflow: hidden; border: 1px solid var(--secondary-bg);">
                                            <img src="${pageContext.request.contextPath}/<%= product.getImageUrl() %>"
                                                alt="<%= product.getName() %>"
                                                style="width: 100%; height: 100%; object-fit: cover;">
                                        </div>
                                        <% } %>
                                            <div>
                                                <div
                                                    style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 20px;">
                                                    <div>
                                                        <span class="badge"
                                                            style="margin-bottom: 10px; display: inline-block;">
                                                            <%= product.getCategory() %>
                                                        </span>
                                                        <h1
                                                            style="color: var(--accent-color); margin: 0; font-size: 2.5rem;">
                                                            <%= product.getName() %>
                                                        </h1>
                                                    </div>
                                                    <div style="text-align: right;">
                                                        <p style="color: var(--text-muted); margin-bottom: 5px;">Price
                                                        </p>
                                                        <span
                                                            style="font-size: 2.5rem; font-weight: bold; color: white;">$
                                                            <%= String.format("%.2f", product.getPrice()) %>
                                                        </span>
                                                    </div>
                                                </div>

                                                <hr
                                                    style="border: 0; border-top: 1px solid var(--secondary-bg); margin: 25px 0;">

                                                <div style="margin-bottom: 30px;">
                                                    <h3
                                                        style="color: var(--text-muted); margin-bottom: 15px; font-size: 1rem; text-transform: uppercase; letter-spacing: 1px;">
                                                        Description</h3>
                                                    <p style="font-size: 1.1rem; line-height: 1.6; color: #e2e8f0;">
                                                        <%= product.getDescription() %>
                                                    </p>
                                                </div>

                                                <div
                                                    style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; background: var(--secondary-bg); padding: 20px; border-radius: 8px;">
                                                    <div>
                                                        <p
                                                            style="color: var(--text-muted); margin-bottom: 5px; font-size: 0.8rem;">
                                                            Availability</p>
                                                        <p style="color: white; font-weight: 500;">
                                                            <i class="fas fa-check-circle"
                                                                style="color: var(--success);"></i>
                                                            <%= product.getQuantity()> 0 ? "In Stock" : "Out of Stock"
                                                                %>
                                                                (<%= product.getQuantity() %> units)
                                                        </p>
                                                    </div>
                                                    <div>
                                                        <p
                                                            style="color: var(--text-muted); margin-bottom: 5px; font-size: 0.8rem;">
                                                            Product ID</p>
                                                        <p style="color: white; font-weight: 500;">#<%= product.getId()
                                                                %>
                                                        </p>
                                                    </div>
                                                </div>
                                            </div>
                                </div>
                        </main>

                    </body>

                    </html>