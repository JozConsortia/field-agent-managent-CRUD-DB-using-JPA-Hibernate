<%@page import="za.az.model.entities.AgentEntity"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Search Result</title>
        <style>
            body {
                background: #e1f5fe;
                font-family: 'Segoe UI', sans-serif;
                display: flex;
                justify-content: center;
                padding: 40px;
            }
            .result-card {
                background: white;
                border-radius: 28px;
                padding: 30px;
                width: 550px;
                box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            }
            table { width: 100%; border-collapse: collapse; }
            td { padding: 8px; border-bottom: 1px solid #eee; }
            a { color: #0277bd; text-decoration: none; }
        </style>
        <script src="script.js" defer></script>
    </head>
    <body>
        <div class="result-card">
            <h1>📇 Agent Details</h1>
            <%
                AgentEntity agent = (AgentEntity) request.getAttribute("agent");
            %>
            <table>
                <tr><td><b>ID</b></td><td><%=agent.getId()%></td></tr>
                <tr><td><b>Name</b></td><td><%=agent.getName()%></td></tr>
                <tr><td><b>Age</b></td><td><%=agent.getAge()%></td></tr>
                <tr><td><b>Date of birth</b></td><td><%=agent.getDateOfBirth()%></td></tr>
                <tr><td><b>Gender</b></td><td><%=agent.getGender()%></td></tr>
                <tr><td><b>Marital Status</b></td><td><%=agent.getMaritialStatus()%></td></tr>
            </table>
            <p>✔️ Agent found successfully.</p>
            <ol>
                <li><a href="index.html">Home</a></li>
                <li><a href="menu.jsp">Menu</a></li>
            </ol>
        </div>
    </body>
</html>