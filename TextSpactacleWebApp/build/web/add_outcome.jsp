<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Outcome</title>
        <style>
            body {
                background: #dcedc8;
                font-family: 'Segoe UI', sans-serif;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
            }
            .card {
                background: white;
                border-radius: 32px;
                padding: 40px;
                max-width: 550px;
                text-align: center;
                box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            }
            h1 { color: #2e7d32; }
            .success { font-size: 1.2rem; margin: 20px 0; }
            ol { text-align: left; display: inline-block; margin-top: 20px; }
            li { margin: 12px 0; }
            a { color: #1976d2; text-decoration: none; }
        </style>
        <script src="script.js" defer></script>
    </head>
    <body>
        <div class="card">
            <h1>✅ Agent Added</h1>
            <%
                String name = (String)request.getAttribute("name");
                Long id = (Long)request.getAttribute("id");
            %>
            <div class="success">
                Agent <strong><%= name %></strong> of ID <strong><%= id %></strong> has been successfully added to the database.
            </div>
            <ol>
                <li>Click <a href="index.html">here</a> to go home.</li>
                <li>Click <a href="menu.jsp">here</a> to go to menu.</li>
                <li>Click <a href="add_agent.jsp">here</a> to add another agent.</li>
            </ol>
        </div>
    </body>
</html>