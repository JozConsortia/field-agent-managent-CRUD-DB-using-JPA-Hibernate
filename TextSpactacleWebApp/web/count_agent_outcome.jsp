<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Count Result</title>
        <style>
            body {
                background: #b2fab4;
                font-family: 'Segoe UI', sans-serif;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }
            .result {
                background: white;
                border-radius: 28px;
                padding: 35px;
                text-align: center;
            }
        </style>
        <script src="script.js" defer></script>
    </head>
    <body>
        <div class="result">
            <h1>📊 Agent Count</h1>
            <%
                Integer count = (Integer) request.getAttribute("count");
            %>
            <p>There are <strong><%= count %></strong> agent(s) in the database.</p>
            <ol>
                <li><a href="index.html">Home</a></li>
                <li><a href="menu.jsp">Menu</a></li>
                <li><a href="add_agent.jsp">Add Agent</a></li>
            </ol>
        </div>
    </body>
</html>