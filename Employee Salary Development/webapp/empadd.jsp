<%-- empadd.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.EmployeeDAO" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Employee</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
        }
        
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            text-align: center;
        }
        
        .header h1 {
            font-size: 1.8em;
        }
        
        .header p {
            font-size: 0.9em;
            opacity: 0.9;
            margin-top: 5px;
        }
        
        .form-container {
            padding: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }
        
        input, select {
            width: 100%;
            padding: 10px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        
        input:focus, select:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .error {
            color: #e74c3c;
            font-size: 0.85em;
            margin-top: 5px;
            display: block;
        }
        
        .success {
            background: #d4edda;
            color: #155724;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #28a745;
        }
        
        .error-msg {
            background: #f8d7da;
            color: #721c24;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #dc3545;
        }
        
        .btn-submit {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            width: 100%;
            transition: transform 0.2s;
        }
        
        .btn-submit:hover {
            transform: translateY(-2px);
        }
        
        .btn-back {
            display: inline-block;
            margin-top: 15px;
            text-align: center;
            width: 100%;
            padding: 10px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: background 0.3s;
        }
        
        .btn-back:hover {
            background: #5a6268;
        }
        
        .info-card {
            background: #e7f3ff;
            padding: 15px;
            border-radius: 8px;
            margin-top: 20px;
            border-left: 4px solid #2196f3;
        }
        
        .info-card h4 {
            color: #1976d2;
            margin-bottom: 10px;
        }
        
        .info-card p {
            color: #555;
            font-size: 0.9em;
            line-height: 1.5;
        }
        
        .auto-id-box {
            background: linear-gradient(135deg, #667eea20 0%, #764ba220 100%);
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            text-align: center;
            border: 2px solid #667eea;
        }
        
        .auto-id-label {
            font-size: 0.85em;
            color: #666;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 8px;
        }
        
        .auto-id-value {
            font-size: 2.5em;
            font-weight: bold;
            color: #667eea;
            margin: 10px 0;
        }
        
        .auto-id-badge {
            display: inline-block;
            background: #28a745;
            color: white;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.75em;
        }
        
        .required-star {
            color: #dc3545;
            margin-left: 3px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>➕ Add New Employee</h1>
            <p>Employee ID will be auto-generated automatically</p>
        </div>
        
        <div class="form-container">
            <% if(request.getAttribute("successMessage") != null) { %>
                <div class="success">
                    ✓ <%= request.getAttribute("successMessage") %>
                </div>
            <% } %>
            
            <% if(request.getAttribute("errorMessage") != null) { %>
                <div class="error-msg">
                    ✗ <%= request.getAttribute("errorMessage") %>
                </div>
            <% } %>
            
            <!-- Display Next Available ID (Auto-increment preview) -->
            <div class="auto-id-box">
                <div class="auto-id-label">🔑 Next Employee ID (Auto-generated)</div>
                <div class="auto-id-value">
                    <% 
                        EmployeeDAO dao = new EmployeeDAO();
                        int nextId = dao.getNextEmployeeId();
                    %>
                    <%= nextId %>
                </div>
                <div class="auto-id-badge">✨ Will be assigned automatically when you add</div>
            </div>
            
            <form action="AddEmployeeServlet" method="post">
                <div class="form-group">
                    <label>Employee Name <span class="required-star">*</span></label>
                    <input type="text" name="empName" value="${param.empName}" placeholder="Enter full name" required>
                    <% if(request.getAttribute("empNameError") != null) { %>
                        <span class="error"><%= request.getAttribute("empNameError") %></span>
                    <% } %>
                </div>
                
                <div class="form-group">
                    <label>Date of Joining <span class="required-star">*</span></label>
                    <input type="date" name="doj" value="${param.doj}" required>
                    <% if(request.getAttribute("dojError") != null) { %>
                        <span class="error"><%= request.getAttribute("dojError") %></span>
                    <% } %>
                </div>
                
                <div class="form-group">
                    <label>Gender <span class="required-star">*</span></label>
                    <select name="gender" required>
                        <option value="">Select Gender</option>
                        <option value="Male" ${param.gender == 'Male' ? 'selected' : ''}>Male</option>
                        <option value="Female" ${param.gender == 'Female' ? 'selected' : ''}>Female</option>
                        <option value="Other" ${param.gender == 'Other' ? 'selected' : ''}>Other</option>
                    </select>
                    <% if(request.getAttribute("genderError") != null) { %>
                        <span class="error"><%= request.getAttribute("genderError") %></span>
                    <% } %>
                </div>
                
                <div class="form-group">
                    <label>Basic Salary <span class="required-star">*</span></label>
                    <input type="number" step="0.01" name="bsalary" value="${param.bsalary}" placeholder="Enter basic salary" required>
                    <% if(request.getAttribute("bsalaryError") != null) { %>
                        <span class="error"><%= request.getAttribute("bsalaryError") %></span>
                    <% } %>
                </div>
                
                <button type="submit" class="btn-submit">Add Employee</button>
                <a href="index.jsp" class="btn-back">← Back to Home</a>
            </form>
            
            <div class="info-card">
                <h4>📝 Instructions:</h4>
                <p>• Employee ID will be <strong>automatically generated</strong> by the system<br>
                   • No need to enter or click anything for Employee ID<br>
                   • The next available ID is shown above<br>
                   • Name should contain only letters and spaces<br>
                   • All fields are mandatory<br>
                   • Salary should be a positive number</p>
            </div>
        </div>
    </div>
</body>
</html>