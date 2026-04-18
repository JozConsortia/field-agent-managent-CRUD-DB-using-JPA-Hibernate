<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Count Agents</title>
        <style>
            body {
                background: #b3e5fc;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }
            .count-card {
                background: white;
                padding: 40px;
                border-radius: 28px;
                text-align: center;
            }
            .btn {
                background: #0288d1;
                color: white;
                border: none;
                padding: 12px 28px;
                border-radius: 40px;
                font-size: 1rem;
                cursor: pointer;
            }
        </style>
        <script src="script.js" defer></script>
    </head>
    <body>
        <div class="count-card">
            <h1>🔢 Count Agents</h1>
            <p>Click the button to get the total number of agents in the database.</p>
            <form action="GetAgentServlet.do" method="GET">
                <input type="submit" value="Count Agent" class="btn"/>
            </form>
            <a href="menu.jsp">← Back</a>
        </div>
    </body>
</html>