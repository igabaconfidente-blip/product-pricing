<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.pricing.dao.ProductDAO" %>
<%@ page import="com.pricing.model.Product" %>
<%@ page import="com.pricing.model.User" %>
<%@ page import="com.pricing.util.DBConnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null || !"admin".equals(loggedInUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String idStr = request.getParameter("id");
    if (idStr == null) {
        response.sendRedirect("manage_products.jsp");
        return;
    }
    int productId = Integer.parseInt(idStr);
    ProductDAO dao = new ProductDAO();
    Product p = dao.getProductById(productId);
    if (p == null) {
        response.sendRedirect("manage_products.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Price History - <%= p.getName() %></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="dashboard-layout">
    <jsp:include page="/WEB-INF/fragments/admin_sidebar.jsp" />
    <main class="main-content">
        <header style="margin-bottom: 30px;">
            <h1 style="color: var(--accent-color);">Price Change History</h1>
            <p style="color: var(--text-muted);">Tracking price adjustments for: <strong><%= p.getName() %></strong></p>
        </header>

        <div class="card">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Old Price</th>
                        <th>New Price</th>
                        <th>Change</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    String query = "SELECT * FROM price_history WHERE product_id = ? ORDER BY change_date DESC";
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement pstmt = conn.prepareStatement(query)) {
                        pstmt.setInt(1, productId);
                        ResultSet rs = pstmt.executeQuery();
                        boolean hasHistory = false;
                        while (rs.next()) {
                            hasHistory = true;
                            double oldPrice = rs.getDouble("old_price");
                            double newPrice = rs.getDouble("new_price");
                            double diff = newPrice - oldPrice;
                            String color = diff > 0 ? "var(--danger)" : "var(--success)";
                            String sign = diff > 0 ? "+" : "";
                %>
                    <tr>
                        <td>
                            <%
                                java.text.SimpleDateFormat historySdf = new java.text.SimpleDateFormat("MM/dd/yyyy hh:mm a");
                                out.print(historySdf.format(rs.getTimestamp("change_date")));
                            %>
                        </td>
                        <td>$<%= String.format("%.2f", oldPrice) %></td>
                        <td>$<%= String.format("%.2f", newPrice) %></td>
                        <td style="color: <%= color %>; font-weight: bold;">
                            <%= sign %><%= String.format("%.2f", diff) %>
                        </td>
                    </tr>
                <%
                        }
                        if (!hasHistory) {
                %>
                    <tr>
                        <td colspan="4" style="text-align: center; padding: 20px;">No price changes recorded yet.</td>
                    </tr>
                <%
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                %>
                </tbody>
            </table>
            <div style="margin-top: 20px;">
                <a href="manage_products.jsp" class="btn">Back to Products</a>
            </div>
        </div>
    </main>
</body>
</html>
