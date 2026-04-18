<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Agent</title>
        <style>
            body {
                background: #ffe0b2;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                font-family: 'Segoe UI', sans-serif;
            }
            .edit-panel {
                background: white;
                border-radius: 28px;
                padding: 35px;
                width: 450px;
            }
            input {
                width: 100%;
                padding: 10px;
                margin: 10px 0;
                border-radius: 40px;
                border: 1px solid #ccc;
            }
            .btn {
                background: #ef6c00;
                color: white;
                border: none;
                padding: 12px;
                border-radius: 40px;
                font-weight: bold;
                width: 100%;
                cursor: pointer;
            }
        </style>
        <script src="script.js"></script>
    </head>
    <body>
        <div class="edit-panel">
            <h1>✏️ Edit Agent</h1>
            <p>Enter ID and new age (only age can be updated)</p>
            <form action="EditAgentServlet.do" method="POST" onsubmit="return validateEditForm()">
                <input name="id" type="text" placeholder="Agent ID" required/>
                <input name="age" type="text" placeholder="New Age" required/>
                <input type="submit" value="EDIT AGENT" class="btn"/>
            </form>
            <a href="menu.jsp" style="display:block; margin-top:20px;">← Menu</a>
        </div>
    </body>
</html>