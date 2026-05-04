<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.pricing.dao.ProductDAO" %>
        <%@ page import="com.pricing.dao.UserDAO" %>
            <%@ page import="com.pricing.model.User" %>
                <%@ page import="com.pricing.model.Product" %>
                <% 
    User loggedInUser = (User) session.getAttribute("user"); 
    if (loggedInUser == null || !"admin".equals(loggedInUser.getRole())) { 
        response.sendRedirect(request.getContextPath() + "/login.jsp"); 
        return; 
    } 
    ProductDAO productDAO = new ProductDAO(); 
    UserDAO userDAO = new UserDAO();
    int totalProducts = productDAO.getTotalProducts(); 
    int totalUsers = userDAO.getTotalUsers(); 
    int totalCategories = productDAO.getTotalCategories(); 
    int totalStock = productDAO.getTotalStock(); 
    
    double totalProjectedProfit = 0;
    int lowStockCount = 0;
    java.util.List<Product> allProducts = productDAO.getAllProducts();
    for (Product p : allProducts) {
        double currentPrice = p.getPrice();
        if (p.isOnPromotion() && (p.getPromotionExpiryDate() == null || p.getPromotionExpiryDate().after(new java.sql.Timestamp(System.currentTimeMillis())))) {
            currentPrice = p.getPrice() * (1 - p.getDiscountPercentage() / 100);
        }
        totalProjectedProfit += (currentPrice - p.getCostPrice()) * p.getQuantity();
        if (p.getQuantity() <= p.getLowStockThreshold()) {
            lowStockCount++;
        }
    }
%>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>Admin Dashboard - Product & Pricing System</title>
                        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
                        <link rel="stylesheet"
                            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                    </head>

                    <body class="dashboard-layout">

                        <jsp:include page="/WEB-INF/fragments/admin_sidebar.jsp" />

                        <main class="main-content">
                            <header
                                style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
                                <div>
                                    <h1 style="color: var(--accent-color);">Welcome, <%= loggedInUser.getFullname() %>!
                                    </h1>
                                    <p style="color: var(--text-muted);">Here's what's happening in your system today.
                                    </p>
                                </div>
                                <div class="user-profile" style="display: flex; align-items: center; gap: 10px;">
                                    <span class="badge badge-admin">Administrator</span>
                                </div>
                            </header>

                            <section class="stats-grid">
                                <div class="stat-card">
                                    <span class="stat-number">
                                        <%= totalProducts %>
                                    </span>
                                    <span class="stat-label">Total Products</span>
                                </div>
                                <div class="stat-card">
                                    <span class="stat-number">
                                        <%= totalUsers %>
                                    </span>
                                    <span class="stat-label">Registered Users</span>
                                </div>
                                <div class="stat-card">
                                    <span class="stat-number">
                                        <%= totalCategories %>
                                    </span>
                                    <span class="stat-label">Categories</span>
                                </div>
                                <div class="stat-card">
                                    <span class="stat-number">
                                        <%= totalStock %>
                                    </span>
                                    <span class="stat-label">Total Stock</span>
                                </div>
                                <div class="stat-card" style="border-left: 4px solid var(--success);">
                                    <span class="stat-number" style="color: var(--success);">
                                        $<%= String.format("%.2f", totalProjectedProfit) %>
                                    </span>
                                    <span class="stat-label">Projected Profit</span>
                                </div>
                                <a href="manage_products.jsp?filter=lowstock" class="stat-card-link" style="text-decoration: none; display: block;">
                                    <div class="stat-card" style="border-left: 4px solid var(--warning); transition: transform 0.2s; cursor: pointer;" onmouseover="this.style.transform='translateY(-5px)'" onmouseout="this.style.transform='translateY(0)'">
                                        <span class="stat-number" style="color: var(--warning);">
                                            <%= lowStockCount %>
                                        </span>
                                        <span class="stat-label">Low Stock items</span>
                                    </div>
                                </a>
                                <a href="manage_products.jsp?filter=promo" class="stat-card-link" style="text-decoration: none; display: block;">
                                    <div class="stat-card" style="border-left: 4px solid var(--danger); transition: transform 0.2s; cursor: pointer;" onmouseover="this.style.transform='translateY(-5px)'" onmouseout="this.style.transform='translateY(0)'">
                                        <% 
                                            int activePromos = 0;
                                            for(com.pricing.model.Product p : allProducts) {
                                                if(p.isOnPromotion() && (p.getPromotionExpiryDate() == null || p.getPromotionExpiryDate().after(new java.sql.Timestamp(System.currentTimeMillis())))) {
                                                    activePromos++;
                                                }
                                            }
                                        %>
                                        <span class="stat-number" style="color: var(--danger);">
                                            <%= activePromos %>
                                        </span>
                                        <span class="stat-label">Active Promotions</span>
                                    </div>
                                </a>
                            </section>

                            <div class="grid-layout"
                                style="display: grid; grid-template-columns: repeat(auto-fit, minmax(400px, 1fr)); gap: 30px;">
                                <div class="card">
                                    <h3>Quick Actions</h3>
                                    <div style="display: flex; gap: 10px; margin-top: 20px;">
                                        <a href="manage_products.jsp" class="btn">View Products</a>
                                        <a href="${pageContext.request.contextPath}/admin/add_product.jsp" class="btn"
                                            style="background-color: var(--secondary-bg); border: 1px solid var(--accent-color); color: var(--accent-color);">Add
                                            New Product</a>
                                    </div>
                                </div>
                                <div class="card">
                                    <h3>System Status</h3>
                                    <p style="margin-top: 20px; color: var(--text-muted);">Database: <span
                                            style="color: var(--success);">Connected</span></p>
                                    <p style="color: var(--text-muted);">Server: <span
                                            style="color: var(--success);">Online</span></p>
                                </div>
                            </div>
                        </main>

                    </body>

                    </html>