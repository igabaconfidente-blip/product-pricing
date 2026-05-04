<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.pricing.dao.ProductDAO" %>
        <%@ page import="com.pricing.model.Product" %>
            <%@ page import="com.pricing.model.User" %>
                <% User loggedInUser=(User) session.getAttribute("user"); if (loggedInUser==null ||
                    !"admin".equals(loggedInUser.getRole())) { response.sendRedirect(request.getContextPath()
                    + "/login.jsp" ); return; } String idStr=request.getParameter("id"); if (idStr==null) {
                    response.sendRedirect("manage_products.jsp"); return; } int id=Integer.parseInt(idStr); ProductDAO
                    dao=new ProductDAO(); Product p=dao.getProductById(id); if (p==null) {
                    response.sendRedirect("manage_products.jsp"); return; } %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>Edit Product - Product & Pricing System</title>
                        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
                        <link rel="stylesheet"
                            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                    </head>

                    <body class="dashboard-layout">

                        <jsp:include page="/WEB-INF/fragments/admin_sidebar.jsp" />

                        <main class="main-content">
                            <header style="margin-bottom: 30px;">
                                <h1 style="color: var(--accent-color);">Edit Product</h1>
                                <p style="color: var(--text-muted);">Update the product details below.</p>
                            </header>

                            <div class="card" style="max-width: 600px;">
                                <form action="${pageContext.request.contextPath}/products/update" method="post"
                                    enctype="multipart/form-data">
                                    <input type="hidden" name="id" value="<%= p.getId() %>">
                                    <input type="hidden" name="existingImageUrl"
                                        value="<%= p.getImageUrl() != null ? p.getImageUrl() : "" %>">
                                    <div class="form-group">
                                        <label for="name">Product Name</label>
                                        <input type="text" id="name" name="name" class="form-control"
                                            value="<%= p.getName() %>" required>
                                    </div>
                                    <div class="grid-layout"
                                        style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                                        <div class="form-group">
                                            <label for="category">Category</label>
                                            <input type="text" id="category" name="category" class="form-control"
                                                value="<%= p.getCategory() %>" required>
                                        </div>
                                        <div class="form-group">
                                            <label for="price">Price ($)</label>
                                            <input type="number" id="price" name="price" step="0.01"
                                                class="form-control" value="<%= p.getPrice() %>" required>
                                        </div>
                                    </div>
                                    <div class="grid-layout" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                                        <div class="form-group" style="display: flex; align-items: center; gap: 10px; padding-top: 10px;">
                                            <input type="checkbox" id="onPromotion" name="onPromotion" <%= p.isOnPromotion() ? "checked" : "" %> style="width: 20px; height: 20px; cursor: pointer;">
                                            <label for="onPromotion" style="margin: 0; cursor: pointer;">On Promotion</label>
                                        </div>
                                        <div class="form-group">
                                            <label for="discountPercentage">Discount (%)</label>
                                            <input type="number" id="discountPercentage" name="discountPercentage" step="0.01" min="0" max="100" class="form-control"
                                                value="<%= p.getDiscountPercentage() %>">
                                        </div>
                                    </div>
                                    <div class="grid-layout" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                                        <div class="form-group">
                                            <label for="costPrice">Cost Price ($)</label>
                                            <input type="number" id="costPrice" name="costPrice" step="0.01"
                                                class="form-control" value="<%= p.getCostPrice() %>" required>
                                        </div>
                                        <div class="form-group">
                                            <label for="lowStockThreshold">Low Stock Threshold</label>
                                            <input type="number" id="lowStockThreshold" name="lowStockThreshold"
                                                class="form-control" value="<%= p.getLowStockThreshold() %>" required>
                                        </div>
                                    </div>
                                    <div class="grid-layout" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                                        <div class="form-group">
                                            <label for="quantityDiscountThreshold">Quantity Discount Threshold</label>
                                            <input type="number" id="quantityDiscountThreshold" name="quantityDiscountThreshold" class="form-control"
                                                value="<%= p.getQuantityDiscountThreshold() %>">
                                        </div>
                                        <div class="form-group">
                                            <label for="quantityDiscountPercentage">Quantity Discount (%)</label>
                                            <input type="number" id="quantityDiscountPercentage" name="quantityDiscountPercentage" step="0.01" min="0" max="100" class="form-control"
                                                value="<%= p.getQuantityDiscountPercentage() %>">
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label for="promotionExpiryDate">Promotion Expiry Date</label>
                                        <% 
                                            String expiryVal = "";
                                            if (p.getPromotionExpiryDate() != null) {
                                                expiryVal = p.getPromotionExpiryDate().toString().substring(0, 16).replace(" ", "T");
                                            }
                                        %>
                                        <input type="datetime-local" id="promotionExpiryDate" name="promotionExpiryDate" 
                                            class="form-control" value="<%= expiryVal %>">
                                        <small style="color: var(--text-muted);">Current Expiry: <%= p.getPromotionExpiryDate() != null ? p.getPromotionExpiryDate() : "Not set" %></small>
                                    </div>
                                    <div class="form-group">
                                        <label for="quantity">Quantity</label>
                                        <input type="number" id="quantity" name="quantity" class="form-control"
                                            value="<%= p.getQuantity() %>" required>
                                    </div>
                                    <div class="form-group">
                                        <label for="imageFile">Product Image</label>
                                        <% if (p.getImageUrl() !=null && !p.getImageUrl().isEmpty()) { %>
                                            <div style="margin-bottom: 10px;">
                                                <img src="${pageContext.request.contextPath}/<%= p.getImageUrl() %>"
                                                    alt="Current Image"
                                                    style="width: 100px; height: 100px; object-fit: cover; border-radius: 4px;">
                                            </div>
                                            <% } %>
                                                <input type="file" id="imageFile" name="imageFile" class="form-control"
                                                    accept="image/*">
                                                <small style="color: var(--text-muted);">Change image or leave empty to
                                                    keep current.</small>
                                    </div>
                                    <div class="form-group">
                                        <label for="description">Description</label>
                                        <textarea id="description" name="description" class="form-control"
                                            rows="4"><%= p.getDescription() != null ? p.getDescription() : "" %></textarea>
                                    </div>
                                    <div style="display: flex; gap: 15px; margin-top: 20px;">
                                        <button type="submit" class="btn">Update Product</button>
                                        <a href="manage_products.jsp" class="btn"
                                            style="background-color: transparent; border: 1px solid var(--text-muted); color: var(--text-muted);">Cancel</a>
                                    </div>
                                </form>
                            </div>
                        </main>

                    </body>

                    </html>