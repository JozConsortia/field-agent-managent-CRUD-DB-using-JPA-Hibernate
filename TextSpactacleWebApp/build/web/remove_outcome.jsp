<%@page import="za.az.model.entities.AgentEntity"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Remove Outcome</title>
        <style>
            body {
                background: #f8bbd0;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }
            .outcome {
                background: white;
                border-radius: 28px;
                padding: 35px;
                text-align: center;
            }
        </style>
        <script src="script.js" defer></script>
    </head>
    <body>
        <div class="outcome">
            <h1>🗑️ Agent Removed</h1>
            <%
                AgentEntity agent = (AgentEntity)request.getAttribute("agent");
                Long id = agent.getId();
            %>
            <p>Agent ID <strong><%= id %></strong> has been successfully removed from the database.</p>
            <ol>
                <li><a href="index.html">Home</a></li>
                <li><a href="menu.jsp">Menu</a></li>
                <li><a href="add_agent.jsp">Add Agent</a></li>
            </ol>
        </div>
    </body>
</html>