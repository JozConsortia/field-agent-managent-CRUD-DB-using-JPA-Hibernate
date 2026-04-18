<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Outcome</title>
        <style>
            body {
                background: #c5e1a5;
                font-family: 'Segoe UI', sans-serif;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }
            .msg {
                background: white;
                border-radius: 28px;
                padding: 35px;
                text-align: center;
            }
        </style>
        <script src="script.js" defer></script>
    </head>
    <body>
        <div class="msg">
            <h1>✅ Edit Successful</h1>
            <%
                Long id =(Long) request.getAttribute("id");
            %>
            <p>Agent Number <strong><%= id %></strong> has been successfully edited.</p>
            <ol>
                <li><a href="index.html">Home</a></li>
                <li><a href="menu.jsp">Menu</a></li>
                <li><a href="add_agent.jsp">Add Another Agent</a></li>
            </ol>
        </div>
    </body>
</html>