<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="za.az.model.entities.AgentEntity"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>All Agents</title>
        <style>
            body {
                background: #b2dfdb;
                font-family: 'Segoe UI', sans-serif;
                padding: 30px;
            }
            .container {
                max-width: 1000px;
                margin: auto;
                background: white;
                border-radius: 28px;
                padding: 25px;
                box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            }
            .agent-group {
                background: #fafafa;
                margin-bottom: 30px;
                border-radius: 20px;
                padding: 18px;
                border-left: 8px solid #00897b;
            }
            .agent-group p {
                margin: 8px 0;
            }
            hr {
                margin: 20px 0;
            }
            a { color: #00695c; }
        </style>
        <script src="script.js" defer></script>
    </head>
    <body>
        <div class="container">
            <h1>📌 All Agents in Database</h1>
            <%
                List<AgentEntity> agents = (List<AgentEntity>) request.getAttribute("agents");
                if(agents != null && !agents.isEmpty()){
                    for(AgentEntity agent : agents){
            %>
            <div class="agent-group">
                <p><strong>ID:</strong> <%=agent.getId()%></p>
                <p><strong>Name:</strong> <%=agent.getName()%></p>
                <p><strong>Age:</strong> <%=agent.getAge()%></p>
                <p><strong>Gender:</strong> <%=agent.getGender()%></p>
                <p><strong>Date of Birth:</strong> <%=agent.getDateOfBirth()%></p>
                <p><strong>Marital Status:</strong> <%=agent.getMaritialStatus()%></p>
            </div>
            <%
                    }
                } else {
            %>
            <p>⚠️ No agents found in the database.</p>
            <% } %>
            <hr>
            <ol>
                <li><a href="index.html">Home</a></li>
                <li><a href="menu.jsp">Menu</a></li>
                <li><a href="add_agent.jsp">Add New Agent</a></li>
            </ol>
        </div>
    </body>
</html>