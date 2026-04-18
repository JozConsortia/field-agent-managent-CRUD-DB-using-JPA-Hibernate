<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Display All Agents</title>
        <style>
            body {
                background: #cfd8dc;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                font-family: 'Segoe UI', sans-serif;
            }
            .trigger {
                background: white;
                border-radius: 32px;
                padding: 40px;
                text-align: center;
                width: 450px;
            }
            .btn {
                background: #455a64;
                color: white;
                padding: 12px 25px;
                border: none;
                border-radius: 40px;
                font-weight: bold;
                font-size: 1rem;
                cursor: pointer;
            }
        </style>
        <script src="script.js" defer></script>
    </head>
    <body>
        <div class="trigger">
            <h1>📋 Display All Agents</h1>
            <p>Click the button to fetch and view every agent in the database.</p>
            <form action="DisplayAllAgentsServlet.do" method="GET">
                <input type="submit" value="GET ALL AGENTS" class="btn"/>
            </form>
            <a href="menu.jsp" style="display:block; margin-top:20px;">Back to Menu</a>
        </div>
    </body>
</html>