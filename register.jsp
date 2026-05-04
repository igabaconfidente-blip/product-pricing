<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Register - Product & Pricing System</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    </head>

    <body style="display: flex; justify-content: center; align-items: center; height: 100vh;">

        <div class="card" style="width: 400px;">
            <h2 style="text-align: center; color: var(--accent-color); margin-bottom: 20px;">Register</h2>

            <% if (request.getParameter("error") !=null) { %>
                <div style="color: var(--danger); text-align: center; margin-bottom: 10px;">
                    <%= request.getParameter("error") %>
                </div>
                <% } %>

                    <form action="${pageContext.request.contextPath}/auth/register" method="post">
                        <div class="form-group">
                            <label for="fullname">Full Name</label>
                            <input type="text" id="fullname" name="fullname" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Email</label>
                            <input type="email" id="email" name="email" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="password" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label for="role">Register As</label>
                            <select id="role" name="role" class="form-control" required
                                style="padding: 10px; background: rgba(255, 255, 255, 0.05); color: white; border: 1px solid rgba(255, 255, 255, 0.1);">
                                <option value="user" style="background: var(--bg-color);">User</option>
                                <option value="admin" style="background: var(--bg-color);">Admin</option>
                            </select>
                        </div>
                        <button type="submit" class="btn" style="width: 100%;">Register</button>
                    </form>

                    <p style="text-align: center; margin-top: 15px;">
                        Already have an account? <a href="login.jsp">Login</a>
                    </p>
        </div>

    </body>

    </html>