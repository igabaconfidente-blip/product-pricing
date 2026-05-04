<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.pricing.dao.ProductDAO" %>
        <%@ page import="com.pricing.model.Product" %>
            <%@ page import="com.pricing.model.User" %>
                <%@ page import="java.util.List" %>

<% 
    // Security check
    User loggedInUser = (User) session.getAttribute("user"); 
    if (loggedInUser == null) { 
        response.sendRedirect(request.getContextPath() + "/login.jsp"); 
        return; 
    } 
    
    String searchQuery = request.getParameter("search"); 
    String minPriceStr = request.getParameter("minPrice"); 
    String maxPriceStr = request.getParameter("maxPrice"); 
    
    Double minPrice = (minPriceStr != null && !minPriceStr.isEmpty()) ? Double.parseDouble(minPriceStr) : null; 
    Double maxPrice = (maxPriceStr != null && !maxPriceStr.isEmpty()) ? Double.parseDouble(maxPriceStr) : null; 
    
    ProductDAO productDAO = new ProductDAO(); 
    List<Product> products;

    if ((searchQuery != null && !searchQuery.trim().isEmpty()) || minPrice != null || maxPrice != null) {
        products = productDAO.searchProducts(searchQuery, minPrice, maxPrice);
    } else {
        products = productDAO.getAllProducts();
    }

    int totalProducts = productDAO.getTotalProducts();
%>

                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <title>User Dashboard - Product & Pricing System</title>
                            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
                            <link rel="stylesheet"
                                href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                            <style>
                                .scarcity-badge {
                                    background: linear-gradient(45deg, #ff4d4d, #ff8c00);
                                    color: white;
                                    padding: 2px 8px;
                                    border-radius: 4px;
                                    font-size: 0.75rem;
                                    font-weight: bold;
                                    display: inline-flex;
                                    align-items: center;
                                    gap: 5px;
                                    animation: pulse 2s infinite;
                                }
                                .countdown-timer {
                                    background: rgba(var(--accent-color-rgb), 0.1);
                                    border: 1px solid var(--accent-color);
                                    color: var(--accent-color);
                                    padding: 5px 10px;
                                    border-radius: 6px;
                                    font-family: 'Courier New', Courier, monospace;
                                    font-weight: bold;
                                    font-size: 0.9rem;
                                    margin-top: 10px;
                                    display: inline-block;
                                }
                                @keyframes pulse {
                                    0% { transform: scale(1); }
                                    50% { transform: scale(1.05); }
                                    100% { transform: scale(1); }
                                }
                            </style>
                        </head>

                        <body class="dashboard-layout">

                            <jsp:include page="/WEB-INF/fragments/user_sidebar.jsp" />

                            <main class="main-content">
                                <header
                                    style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
                                    <div>
                                        <h1 style="color: var(--accent-color);">Welcome, <%= loggedInUser.getFullname()
                                                %>!</h1>
                                        <p style="color: var(--text-muted);">Browse our catalog and view the latest
                                            pricing.</p>
                                    </div>
                                    <div class="user-profile" style="display: flex; align-items: center; gap: 10px;">
                                        <span class="badge"
                                            style="background: var(--accent-color); color: var(--primary-bg);">Normal
                                            User</span>
                                    </div>
                                </header>

                                <!-- Stats Section -->
                                <section class="stats-grid" style="margin-bottom: 30px;">
                                    <div class="stat-card">
                                        <span class="stat-number">
                                            <%= totalProducts %>
                                        </span>
                                        <span class="stat-label">Available Products</span>
                                    </div>
                                </section>

                                <!-- Search & Filter Bar -->
                                <div class="card" style="margin-bottom: 30px;">
                                    <form action="dashboard.jsp" method="get"
                                        style="display: flex; flex-direction: column; gap: 15px;">
                                        <div style="display: flex; gap: 10px;">
                                            <div style="flex-grow: 1; position: relative;">
                                                <i class="fas fa-search"
                                                    style="position: absolute; left: 15px; top: 12px; color: var(--text-muted);"></i>
                                                <input type="text" name="search" class="form-control"
                                                    style="padding-left: 40px;"
                                                    placeholder="Search products by name or category..."
                                                    value="<%= searchQuery != null ? searchQuery : "" %>">
                                            </div>
                                        </div>

                                        <div style="display: flex; align-items: center; gap: 15px; flex-wrap: wrap;">
                                            <div style="display: flex; align-items: center; gap: 10px;">
                                                <label style="color: var(--text-muted); font-size: 0.9rem;">Price
                                                    Range:</label>
                                                <input type="number" name="minPrice" class="form-control"
                                                    style="width: 100px;" placeholder="Min" step="0.01"
                                                    value="<%= minPriceStr != null ? minPriceStr : "" %>">
                                                <span style="color: var(--text-muted);">to</span>
                                                <input type="number" name="maxPrice" class="form-control"
                                                    style="width: 100px;" placeholder="Max" step="0.01"
                                                    value="<%= maxPriceStr != null ? maxPriceStr : "" %>">
                                            </div>

                                            <div style="margin-left: auto; display: flex; gap: 10px;">
                                                <button type="submit" class="btn">Apply Filters</button>
                                                <% if((searchQuery !=null && !searchQuery.isEmpty()) || minPrice !=null
                                                    || maxPrice !=null) { %>
                                                    <a href="dashboard.jsp" class="btn btn-danger">Reset</a>
                                                    <% } %>
                                            </div>
                                        </div>
                                    </form>
                                </div>

                                <!-- Product Grid -->
                                <div
                                    style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                                    <h2 style="color: var(--accent-color);">Product Catalog</h2>
                                    <% if((searchQuery !=null && !searchQuery.isEmpty()) || minPrice !=null || maxPrice
                                        !=null) { %>
                                        <p style="color: var(--text-muted);">Found <%= products.size() %> result(s) for
                                                "<%= searchQuery !=null ? searchQuery : "" %>"<% if (minPrice !=null ||
                                                        maxPrice !=null) { %> (Price: <%= minPrice !=null ? "$" +
                                                            String.format("%.2f", minPrice) : "Any" %> to <%= maxPrice
                                                                !=null ? "$" + String.format("%.2f", maxPrice) : "Any"
                                                                %>)<% } %>
                                        </p>
                                        <% } %>
                                </div>

                                <% if(products.isEmpty()) { %>
                                    <div class="card" style="text-align: center; padding: 50px;">
                                        <i class="fas fa-box-open"
                                            style="font-size: 3rem; color: var(--text-muted); margin-bottom: 20px;"></i>
                                        <p>No products found matching your criteria.</p>
                                    </div>
                                    <% } else { %>
                                        <div class="grid-layout"
                                            style="display: grid; grid-template-columns: repeat(auto-fill, minmax(220px, 1fr)); gap: 15px;">
                                            <% for(Product p : products) { %>
                                                <div class="card"
                                                    style="display: flex; flex-direction: column; justify-content: space-between; padding: 0; overflow: hidden;">
                                                    <% if (p.getImageUrl() !=null && !p.getImageUrl().isEmpty()) { %>
                                                        <div style="width: 100%; height: 140px; overflow: hidden;">
                                                            <img src="${pageContext.request.contextPath}/<%= p.getImageUrl() %>"
                                                                alt="<%= p.getName() %>"
                                                                style="width: 100%; height: 100%; object-fit: cover;">
                                                        </div>
                                                        <% } else { %>
                                                            <div
                                                                style="width: 100%; height: 140px; background: var(--secondary-bg); display: flex; align-items: center; justify-content: center; color: var(--text-muted); font-size: 1.5rem;">
                                                                <i class="fas fa-image"></i>
                                                            </div>
                                                            <% } %>
                                                                    <div style="padding: 15px;">
                                                                    <div
                                                                        style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 8px;">
                                                                        <h3
                                                                            style="color: var(--accent-color); margin: 0; font-size: 1rem; line-height: 1.2;">
                                                                            <%= p.getName() %>
                                                                        </h3>
                                                                        <div style="display: flex; flex-direction: column; align-items: flex-end; gap: 5px;">
                                                                            <span class="badge">
                                                                                <%= p.getCategory() %>
                                                                            </span>
                                                                            <% 
                                                                                boolean activePromo = p.isOnPromotion();
                                                                                if (activePromo && p.getPromotionExpiryDate() != null && p.getPromotionExpiryDate().before(new java.sql.Timestamp(System.currentTimeMillis()))) {
                                                                                    activePromo = false;
                                                                                }
                                                                                if (activePromo) { 
                                                                            %>
                                                                                <span class="badge" style="background: var(--danger); color: white; font-weight: bold;">
                                                                                    PROMO <%= (int)p.getDiscountPercentage() %>% OFF
                                                                                </span>
                                                                            <% } %>
                                                                            <% if (p.isScarcityActive()) { %>
                                                                                <span class="scarcity-badge">
                                                                                    <i class="fas fa-fire"></i> High Demand
                                                                                </span>
                                                                            <% } %>
                                                                        </div>
                                                                    </div>
                                                                    <p
                                                                        style="color: var(--text-muted); font-size: 0.9rem; margin-bottom: 15px; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; line-clamp: 2; overflow: hidden;">
                                                                        <%= p.getDescription() %>
                                                                    </p>
                                                                        <div style="display: flex; flex-direction: column; gap: 5px;">
                                                                            <% if (activePromo) { 
                                                                                double discountedPrice = p.getEffectivePrice() * (1 - p.getDiscountPercentage()/100);
                                                                            %>
                                                                                <div style="display: flex; align-items: baseline; gap: 8px;">
                                                                                    <span style="font-size: 0.9rem; color: var(--text-muted); text-decoration: line-through;">
                                                                                        $<%= String.format("%.2f", p.getEffectivePrice()) %>
                                                                                    </span>
                                                                                    <span style="font-size: 1.4rem; font-weight: bold; color: var(--danger);">
                                                                                        $<%= String.format("%.2f", discountedPrice) %>
                                                                                    </span>
                                                                                </div>
                                                                                <% if (p.getPromotionExpiryDate() != null) { %>
                                                                                    <div class="countdown-timer" data-expiry="<%= p.getPromotionExpiryDate().getTime() %>">
                                                                                        <i class="fas fa-clock"></i> <span class="timer-text">Loading...</span>
                                                                                    </div>
                                                                                <% } %>
                                                                            <% } else { %>
                                                                                <span style="font-size: 1.4rem; font-weight: bold; color: white;">
                                                                                    $<%= String.format("%.2f", p.getEffectivePrice()) %>
                                                                                </span>
                                                                                <% if (p.isScarcityActive()) { %>
                                                                                    <small style="color: var(--danger); font-size: 0.75rem;">Price adjusted for current demand</small>
                                                                                <% } %>
                                                                            <% } %>
                                                                        </div>
                                                                        <% if (p.getQuantityDiscountThreshold() > 0) { %>
                                                                            <div style="margin-top: 10px; padding: 5px; border: 1px dashed var(--accent-color); border-radius: 4px; font-size: 0.8rem; color: var(--accent-color); text-align: center;">
                                                                                <i class="fas fa-tags"></i> Buy <%= p.getQuantityDiscountThreshold() %>+ & Save <%= (int)p.getQuantityDiscountPercentage() %>%!
                                                                            </div>
                                                                        <% } %>
                                                                        <a href="product_details.jsp?id=<%= p.getId() %>"
                                                                            class="btn"
                                                                            style="padding: 5px 15px; font-size: 0.8rem; margin-top: 15px;">View
                                                                            Details</a>
                                                                </div>
                                                </div>
                                                <% } %>
                                        </div>
                                        <% } %>
                            </main>

                            <script>
                                function updateTimers() {
                                    const timers = document.querySelectorAll('.countdown-timer');
                                    timers.forEach(timer => {
                                        const expiry = parseInt(timer.getAttribute('data-expiry'));
                                        const now = new Date().getTime();
                                        const distance = expiry - now;

                                        if (distance < 0) {
                                            timer.innerHTML = '<i class="fas fa-clock"></i> EXPIRED';
                                            timer.style.color = 'var(--text-muted)';
                                            timer.style.borderColor = 'var(--text-muted)';
                                            return;
                                        }

                                        const hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
                                        const minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
                                        const seconds = Math.floor((distance % (1000 * 60)) / 1000);

                                        timer.querySelector('.timer-text').innerText = 
                                            hours.toString().padStart(2, '0') + "h " + 
                                            minutes.toString().padStart(2, '0') + "m " + 
                                            seconds.toString().padStart(2, '0') + "s left";
                                    });
                                }

                                setInterval(updateTimers, 1000);
                                updateTimers();
                            </script>
                        </body>

                        </html>