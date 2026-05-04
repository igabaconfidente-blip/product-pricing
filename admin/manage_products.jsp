<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.pricing.dao.ProductDAO" %>
        <%@ page import="com.pricing.model.Product" %>
            <%@ page import="com.pricing.model.User" %>
                <%@ page import="java.util.List" %>
                        <% User loggedInUser=(User) session.getAttribute("user"); if (loggedInUser==null ||
                        !"admin".equals(loggedInUser.getRole())) { response.sendRedirect(request.getContextPath()
                        + "/login.jsp" ); return; } ProductDAO productDAO=new ProductDAO(); String
                        search=request.getParameter("search"); String filter=request.getParameter("filter"); List<Product> products;
                        if (search != null && !search.trim().isEmpty()) {
                        products = productDAO.searchProducts(search);
                        } else {
                        products = productDAO.getAllProducts();
                        }

                        if ("promo".equals(filter)) {
                            products = products.stream()
                                .filter(p -> p.isOnPromotion() && (p.getPromotionExpiryDate() == null || p.getPromotionExpiryDate().after(new java.sql.Timestamp(System.currentTimeMillis()))))
                                .collect(java.util.stream.Collectors.toList());
                        } else if ("lowstock".equals(filter)) {
                            products = products.stream()
                                .filter(p -> p.getQuantity() <= p.getLowStockThreshold())
                                .collect(java.util.stream.Collectors.toList());
                        }
                        %>
                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <title>Manage Products - Product & Pricing System</title>
                            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
                            <link rel="stylesheet"
                                href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                        </head>

                        <body class="dashboard-layout">

                            <jsp:include page="/WEB-INF/fragments/admin_sidebar.jsp" />

                            <main class="main-content">
                                <header
                                    style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
                                    <h1 style="color: var(--accent-color);">Manage Products</h1>
                                    <a href="${pageContext.request.contextPath}/admin/add_product.jsp" class="btn">Add
                                        New Product</a>
                                </header>

                                <% String message=(String) session.getAttribute("message"); String messageType=(String)
                                    session.getAttribute("messageType"); if (message !=null) { %>
                                    <div class="alert alert-<%= messageType %>">
                                        <i class="fas fa-<%= messageType.equals(" success") ? "check-circle"
                                            : "exclamation-circle" %>"></i>
                                        <%= message %>
                                    </div>
                                    <% session.removeAttribute("message"); session.removeAttribute("messageType"); } %>

                                        <div class="card" style="margin-bottom: 20px;">
                                            <form action="manage_products.jsp" method="get"
                                                style="display: flex; gap: 10px;">
                                                <input type="text" name="search" class="form-control"
                                                    placeholder="Search by name or category..."
                                                    value="<%= search != null ? search : "" %>">
                                                <button type="submit" class="btn">Search</button>
                                            </form>
                                        </div>

                                        <div class="card">
                                            <table>
                                                <thead>
                                                    <tr>
                                                        <th>ID</th>
                                                        <th>Image</th>
                                                        <th>Name</th>
                                                        <th>Category</th>
                                                        <th>Price</th>
                                                        <th>Cost</th>
                                                        <th>Profit</th>
                                                        <th>Qty</th>
                                                        <th>Actions</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% if (products.isEmpty()) { %>
                                                        <tr>
                                                            <td colspan="7"
                                                                style="text-align: center; padding: 20px; color: var(--text-muted);">
                                                                No products found.</td>
                                                        </tr>
                                                        <% } %>
                                                            <% for (Product product : products) { %>
                                                                <tr>
                                                                    <td>
                                                                        <%= product.getId() %>
                                                                    </td>
                                                                    <td>
                                                                        <% if (product.getImageUrl() !=null &&
                                                                            !product.getImageUrl().isEmpty()) { %>
                                                                            <img src="${pageContext.request.contextPath}/<%= product.getImageUrl() %>"
                                                                                alt="Product"
                                                                                style="width: 40px; height: 40px; object-fit: cover; border-radius: 4px;">
                                                                            <% } else { %>
                                                                                <div
                                                                                    style="width: 40px; height: 40px; background: var(--secondary-bg); border-radius: 4px; display: flex; align-items: center; justify-content: center; font-size: 0.6rem; color: var(--text-muted);">
                                                                                    No Img</div>
                                                                                <% } %>
                                                                    </td>
                                                                    <td>
                                                                        <%= product.getName() %>
                                                                    </td>
                                                                    <td>
                                                                        <%= product.getCategory() %>
                                                                    </td>
                                                                    <td>$<%= String.format("%.2f", product.getPrice()) %></td>
                                                                    <td>$<%= String.format("%.2f", product.getCostPrice()) %></td>
                                                                    <td>
                                                                        <% 
                                                                            double currentPrice = product.getPrice();
                                                                            boolean expired = false;
                                                                            if (product.isOnPromotion()) {
                                                                                if (product.getPromotionExpiryDate() != null && product.getPromotionExpiryDate().before(new java.sql.Timestamp(System.currentTimeMillis()))) {
                                                                                    expired = true;
                                                                                } else {
                                                                                    currentPrice = product.getPrice() * (1 - product.getDiscountPercentage()/100);
                                                                                }
                                                                            }
                                                                            double profit = currentPrice - product.getCostPrice();
                                                                        %>
                                                                        <span style="color: <%= profit >= 0 ? "var(--success)" : "var(--danger)" %>; font-weight: bold;">
                                                                            $<%= String.format("%.2f", profit) %>
                                                                        </span>
                                                                    </td>
                                                                    <td style='<%= product.getQuantity() <= product.getLowStockThreshold() ? "color: var(--danger); font-weight: bold; background: rgba(255, 71, 87, 0.1);" : "" %>'>
                                                                        <%= product.getQuantity() %>
                                                                        <% if (product.getQuantity() <= product.getLowStockThreshold()) { %>
                                                                            <i class="fas fa-exclamation-triangle" title="Low Stock Alert!"></i>
                                                                        <% } %>
                                                                    </td>
                                                                    <td>
                                                                        <a href="edit_product.jsp?id=<%= product.getId() %>" class="btn-icon" title="Edit" style="color: var(--accent-color);">
                                                                            <i class="fas fa-edit"></i>
                                                                        </a>
                                                                        <a href="price_history.jsp?id=<%= product.getId() %>" class="btn-icon" title="Price History" style="color: var(--secondary-color);">
                                                                            <i class="fas fa-history"></i>
                                                                        </a>
                                                                        <a href="${pageContext.request.contextPath}/products/delete?id=<%= product.getId() %>" 
                                                                            onclick="return confirm('Are you sure you want to delete this product?')"
                                                                            style="color: var(--danger);"><i
                                                                                class="fas fa-trash"></i></a>
                                                                    </td>
                                                                </tr>
                                                                <% } %>
                                                </tbody>
                                            </table>
                                        </div>
                            </main>

                        </body>

                        </html>