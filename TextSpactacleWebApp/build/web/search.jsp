<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Search Agent</title>
        <style>
            body {
                background: #ffecb3;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                font-family: 'Segoe UI', sans-serif;
            }
            .search-box {
                background: white;
                padding: 35px;
                border-radius: 28px;
                width: 400px;
                text-align: center;
                box-shadow: 0 12px 24px rgba(0,0,0,0.1);
            }
            input {
                width: 100%;
                padding: 10px;
                margin: 15px 0;
                border-radius: 40px;
                border: 1px solid #ccc;
            }
            button {
                background: #ff8f00;
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 40px;
                font-weight: bold;
                cursor: pointer;
            }
        </style>
        <script src="script.js"></script>
    </head>
    <body>
        <div class="search-box">
            <h1>🔎 Search Agent</h1>
            <p>Enter ID to find agent details</p>
            <form action="SearchAgentServlet.do" method="POST" onsubmit="return validateSearch()">
                <input type="text" name="id" placeholder="Agent ID" required/>
                <button type="submit">Search Agent</button>
            </form>
            <a href="menu.jsp" style="display:inline-block; margin-top:15px;">← Back</a>
        </div>
    </body>
</html>