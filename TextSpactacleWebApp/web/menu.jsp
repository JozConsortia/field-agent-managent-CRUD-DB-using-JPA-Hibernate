<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Menu | Agent Management</title>
        <style>
            * { margin: 0; padding: 0; box-sizing: border-box; }
            body {
                font-family: 'Segoe UI', Roboto, sans-serif;
                background: #e8eaf6;
                padding: 30px 20px;
            }
            .menu-card {
                max-width: 700px;
                margin: 0 auto;
                background: white;
                border-radius: 32px;
                box-shadow: 0 15px 35px rgba(0,0,0,0.1);
                overflow: hidden;
            }
            .title {
                background: #283593;
                color: white;
                padding: 25px;
                text-align: center;
            }
            .title h1 { font-size: 2rem; margin-bottom: 8px; }
            .options {
                padding: 35px 30px;
            }
            .options ol {
                list-style: none;
                padding: 0;
            }
            .options li {
                margin-bottom: 16px;
                background: #f3f4f9;
                padding: 12px 20px;
                border-radius: 50px;
                transition: background 0.2s;
            }
            .options li:hover {
                background: #e8eaf6;
            }
            .options a {
                text-decoration: none;
                font-weight: 600;
                color: #1a237e;
                font-size: 1.1rem;
                display: block;
            }
            .options a:hover {
                text-decoration: underline;
                color: #0d47a1;
            }
            .back-home {
                margin-top: 30px;
                text-align: center;
            }
            .back-home a {
                color: #5c6bc0;
                text-decoration: none;
                font-weight: 500;
            }
            .about-mini {
                background: #fff8e1;
                padding: 18px;
                margin: 0 20px 25px 20px;
                border-radius: 20px;
                font-size: 0.9rem;
                border-left: 5px solid #ffa000;
            }
            footer {
                text-align: center;
                padding: 18px;
                font-size: 0.8rem;
                background: #fafafa;
                border-top: 1px solid #ddd;
            }
        </style>
        <script src="script.js" defer></script>
    </head>
    <body>
        <div class="menu-card">
            <div class="title">
                <h1>📌 Main Menu</h1>
                <p>Select an action to manage agents</p>
            </div>
            <div class="about-mini">
                <strong>✨ Agent Management App</strong><br>
                Complete CRUD operations + count & display all. Use the options below.
            </div>
            <div class="options">
                <ol>
                    <li><a href="add_agent.jsp">➕ Add Agent</a></li>
                    <li><a href="search.jsp">🔍 Search for an Agent</a></li>
                    <li><a href="display_all_agent.jsp">📄 Display All Agents</a></li>
                    <li><a href="edit_agent.jsp">✏️ Edit an Agent</a></li>
                    <li><a href="remove.jsp">❌ Remove an Agent</a></li>
                    <li><a href="count_agent.jsp">🔢 Count Agents</a></li>
                </ol>
                <div class="back-home">
                    <a href="index.html">🏠 Back to Home</a>
                </div>
            </div>
            <footer>Agent System v2.0 | All actions are recorded</footer>
        </div>
    </body>
</html>