<%-- empdisplay.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Employee" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Display Employees</title>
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
            max-width: 1200px;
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
        
        .search-section {
            padding: 25px;
            background: #f8f9fa;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .search-form {
            display: flex;
            gap: 10px;
            max-width: 500px;
            margin: 0 auto;
        }
        
        .search-form input {
            flex: 1;
            padding: 10px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
        }
        
        .search-form button {
            padding: 10px 20px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }
        
        .search-form button:hover {
            background: #5a67d8;
        }
        
        .btn-view-all {
            display: inline-block;
            margin-left: 10px;
            padding: 10px 20px;
            background: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
        
        .table-container {
            padding: 25px;
            overflow-x: auto;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }
        
        th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: 600;
        }
        
        td {
            padding: 12px;
            border-bottom: 1px solid #e0e0e0;
            color: #333;
        }
        
        tr:hover {
            background: #f8f9fa;
        }
        
        .no-data {
            text-align: center;
            padding: 40px;
            color: #666;
            font-size: 1.1em;
        }
        
        .employee-detail {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
        }
        
        .detail-row {
            padding: 10px;
            border-bottom: 1px solid #dee2e6;
        }
        
        .detail-row strong {
            display: inline-block;
            width: 150px;
            color: #555;
        }
        
        .btn-back {
            display: inline-block;
            margin: 20px;
            padding: 10px 20px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            text-align: center;
        }
        
        .btn-back:hover {
            background: #5a6268;
        }
        
        .error-msg {
            background: #f8d7da;
            color: #721c24;
            padding: 12px;
            border-radius: 8px;
            margin: 20px;
            border-left: 4px solid #dc3545;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>📋 Employee Details</h1>
        </div>
        
        <div class="search-section">
            <form action="DisplayEmployeeServlet" method="get" class="search-form">
                <input type="number" name="empno" placeholder="Enter Employee Number to search...">
                <button type="submit">Search</button>
                <a href="DisplayEmployeeServlet" class="btn-view-all">View All</a>
            </form>
        </div>
        
        <div class="table-container">
            <% if(request.getAttribute("errorMessage") != null) { %>
                <div class="error-msg">
                    ✗ <%= request.getAttribute("errorMessage") %>
                </div>
            <% } %>
            
            <% 
                Employee singleEmp = (Employee) request.getAttribute("employee");
                List<Employee> employees = (List<Employee>) request.getAttribute("employees");
                
                if(singleEmp != null) {
            %>
                <h3 style="margin-bottom: 20px; color: #667eea;">Employee Details</h3>
                <div class="employee-detail">
                    <div class="detail-row">
                        <strong>Employee Number:</strong> <%= singleEmp.getEmpno() %>
                    </div>
                    <div class="detail-row">
                        <strong>Employee Name:</strong> <%= singleEmp.getEmpName() %>
                    </div>
                    <div class="detail-row">
                        <strong>Date of Joining:</strong> <%= singleEmp.getDojFormatted() %>
                    </div>
                    <div class="detail-row">
                        <strong>Gender:</strong> <%= singleEmp.getGender() %>
                    </div>
                    <div class="detail-row">
                        <strong>Basic Salary:</strong> $<%= String.format("%,.2f", singleEmp.getBsalary()) %>
                    </div>
                </div>
            <% } else if(employees != null && !employees.isEmpty()) { %>
                <table>
                    <thead>
                        <tr>
                            <th>Emp No</th>
                            <th>Employee Name</th>
                            <th>Date of Joining</th>
                            <th>Gender</th>
                            <th>Basic Salary</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for(Employee emp : employees) { %>
                            <tr>
                                <td><%= emp.getEmpno() %></td>
                                <td><%= emp.getEmpName() %></td>
                                <td><%= emp.getDojFormatted() %></td>
                                <td><%= emp.getGender() %></td>
                                <td>$<%= String.format("%,.2f", emp.getBsalary()) %></td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else if(employees != null && employees.isEmpty()) { %>
                <div class="no-data">
                    <p>📭 No employees found in the database.</p>
                    <p style="margin-top: 10px;">Click "View All" to see all employees or add new employees.</p>
                </div>
            <% } %>
        </div>
        
        <a href="index.jsp" class="btn-back">← Back to Home</a>
    </div>
</body>
</html>	