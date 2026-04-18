<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Agent</title>
        <style>
            body {
                background: #c8e6e9;
                font-family: 'Segoe UI', sans-serif;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
                margin: 0;
                padding: 20px;
            }
            .form-container {
                background: white;
                max-width: 550px;
                width: 100%;
                border-radius: 28px;
                box-shadow: 0 12px 28px rgba(0,0,0,0.1);
                padding: 30px 35px;
            }
            h1 {
                color: #00796b;
                border-left: 6px solid #00796b;
                padding-left: 15px;
                margin-bottom: 20px;
            }
            .desc {
                color: #555;
                margin-bottom: 25px;
                font-size: 0.95rem;
            }
            table {
                width: 100%;
            }
            td {
                padding: 10px 5px;
            }
            input, select {
                width: 100%;
                padding: 10px 12px;
                border: 1px solid #ccc;
                border-radius: 28px;
                font-size: 1rem;
                transition: 0.2s;
            }
            input:focus, select:focus {
                border-color: #00796b;
                outline: none;
                box-shadow: 0 0 0 2px rgba(0,121,107,0.2);
            }
            .submit-btn {
                background: #00796b;
                color: white;
                border: none;
                padding: 12px 20px;
                border-radius: 40px;
                font-weight: bold;
                font-size: 1rem;
                cursor: pointer;
                width: 100%;
                transition: background 0.2s;
            }
            .submit-btn:hover {
                background: #004d40;
            }
            .back-link {
                display: inline-block;
                margin-top: 20px;
                text-align: center;
                width: 100%;
                text-decoration: none;
                color: #00695c;
            }
        </style>
        <script src="script.js"></script>
    </head>
    <body>
        <div class="form-container">
            <h1>➕ Add New Agent</h1>
            <div class="desc">Fill in all fields below. Client-side validation will help you.</div>
            <form action="AddAgentServlet.do" method="POST" onsubmit="return validateAddAgentForm()">
                <table>
                    <tr><td><b>ID</b></td><td><input type="text" name="id" required/></td></tr>
                    <tr><td><b>Name</b></td><td><input name="name" type="text" required/></td></tr>
                    <tr><td><b>Age</b></td><td><input name="age" type="text" required/></td></tr>
                    <tr>
                        <td><b>Gender</b></td>
                        <td>
                            <select name="gender">
                                <option value="male">Male</option>
                                <option value="female">Female</option>
                            </select>
                        </td>
                    </tr>
                    <tr><td><b>Date of Birth</b></td><td><input name="dob" type="date" required/></td></tr>
                    <tr>
                        <td><b>Marital Status</b></td>
                        <td>
                            <select name="maritalStatus">
                                <option value="single">Single</option>
                                <option value="married">Married</option>
                                <option value="divorced">Divorced</option>
                                <option value="widow">Widow</option>
                            </select>
                        </td>
                    </tr>
                    <tr><td colspan="2"><input type="submit" value="Add Agent" class="submit-btn"/></td></tr>
                </table>
            </form>
            <a href="menu.jsp" class="back-link">← Back to Menu</a>
        </div>
    </body>
</html>