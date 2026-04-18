<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Remove Agent</title>
        <style>
            body {
                background: #ffcdd2;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                font-family: 'Segoe UI', sans-serif;
            }
            .remove-box {
                background: white;
                border-radius: 28px;
                padding: 35px;
                width: 400px;
                text-align: center;
            }
            input {
                padding: 10px;
                width: 90%;
                margin: 15px 0;
                border-radius: 40px;
                border: 1px solid #ccc;
            }
            .danger-btn {
                background: #c62828;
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
        <div class="remove-box">
            <h1>⚠️ Remove Agent</h1>
            <p>Enter ID of the agent to delete permanently.</p>
            <form action="RemoveAgentServlet.do" method="POST" onsubmit="return confirmRemove()">
                <input type="text" name="id" placeholder="Agent ID" required/>
                <input type="submit" value="Remove Agent" class="danger-btn"/>
            </form>
            <a href="menu.jsp">Cancel</a>
        </div>
    </body>
</html>