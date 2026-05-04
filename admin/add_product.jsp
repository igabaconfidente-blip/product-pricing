<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.pricing.model.User" %>
        <% User loggedInUser=(User) session.getAttribute("user"); if (loggedInUser==null ||
            !"admin".equals(loggedInUser.getRole())) { response.sendRedirect(request.getContextPath() + "/login.jsp" );
            return; } %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>Add Product - Product & Pricing System</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="dashboard-layout">

                <jsp:include page="/WEB-INF/fragments/admin_sidebar.jsp" />

                <main class="main-content">
                    <header style="margin-bottom: 30px;">
                        <h1 style="color: var(--accent-color);">Add New Product</h1>
                        <p style="color: var(--text-muted);">Fill in the details to list a new product in the system.
                        </p>
                    </header>

                    <div class="card" style="max-width: 600px;">
                        <form action="${pageContext.request.contextPath}/products/add" method="post"
                            enctype="multipart/form-data">
                            <div class="form-group">
                                <label for="name">Product Name</label>
                                <input type="text" id="name" name="name" class="form-control"
                                    placeholder="e.g. Premium Wireless Headphones" required>
                            </div>
                            <div class="grid-layout" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                                <div class="form-group">
                                    <label for="category">Category</label>
                                    <input type="text" id="category" name="category" class="form-control"
                                        placeholder="e.g. Electronics" required>
                                </div>
                                <div class="form-group">
                                    <label for="price">Price ($)</label>
                                    <input type="number" id="price" name="price" step="0.01" class="form-control"
                                        placeholder="0.00" required>
                                </div>
                            </div>
                            <div class="grid-layout" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                                <div class="form-group" style="display: flex; align-items: center; gap: 10px; padding-top: 10px;">
                                    <input type="checkbox" id="onPromotion" name="onPromotion" style="width: 20px; height: 20px; cursor: pointer;">
                                    <label for="onPromotion" style="margin: 0; cursor: pointer;">On Promotion</label>
                                </div>
                                <div class="form-group">
                                    <label for="discountPercentage">Discount (%)</label>
                                    <input type="number" id="discountPercentage" name="discountPercentage" step="0.01" min="0" max="100" class="form-control"
                                        placeholder="0.00">
                                </div>
                            </div>
                            <div class="grid-layout" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                                <div class="form-group">
                                    <label for="costPrice">Cost Price ($)</label>
                                    <input type="number" id="costPrice" name="costPrice" step="0.01" class="form-control"
                                        placeholder="0.00" required>
                                </div>
                                <div class="form-group">
                                    <label for="lowStockThreshold">Low Stock Threshold</label>
                                    <input type="number" id="lowStockThreshold" name="lowStockThreshold" class="form-control" 
                                        placeholder="10" value="10" required>
                                </div>
                            </div>
                            <div class="grid-layout" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                                <div class="form-group">
                                    <label for="quantityDiscountThreshold">Quantity Discount Threshold</label>
                                    <input type="number" id="quantityDiscountThreshold" name="quantityDiscountThreshold" class="form-control"
                                        placeholder="e.g. 5" value="0">
                                </div>
                                <div class="form-group">
                                    <label for="quantityDiscountPercentage">Quantity Discount (%)</label>
                                    <input type="number" id="quantityDiscountPercentage" name="quantityDiscountPercentage" step="0.01" min="0" max="100" class="form-control"
                                        placeholder="0.00" value="0">
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="promotionExpiryDate">Promotion Expiry Date</label>
                                <input type="datetime-local" id="promotionExpiryDate" name="promotionExpiryDate" class="form-control">
                                <small style="color: var(--text-muted);">Optional: Set when the promotion should end.</small>
                            </div>
                            <div class="form-group">
                                <label for="quantity">Initial Quantity</label>
                                <input type="number" id="quantity" name="quantity" class="form-control" placeholder="0"
                                    required>
                            </div>
                            <div class="form-group">
                                <label for="imageFile">Product Image</label>
                                <input type="file" id="imageFile" name="imageFile" class="form-control"
                                    accept="image/*">
                                <small style="color: var(--text-muted);">Optional: Choose an image from your
                                    device.</small>
                            </div>
                            <div class="form-group">
                                <label for="description">Description</label>
                                <textarea id="description" name="description" class="form-control" rows="4"
                                    placeholder="Describe the product features..."></textarea>
                            </div>
                            <div style="display: flex; gap: 15px; margin-top: 20px;">
                                <button type="submit" class="btn">Create Product</button>
                                <a href="manage_products.jsp" class="btn"
                                    style="background-color: transparent; border: 1px solid var(--text-muted); color: var(--text-muted);">Cancel</a>
                            </div>
                        </form>
                    </div>
                </main>

            </body>

            </html>