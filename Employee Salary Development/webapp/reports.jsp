<%-- reports.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Employee" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Reports</title>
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
        
        .reports-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            padding: 30px;
        }
        
        .report-card {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .report-card h3 {
            color: #667eea;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #667eea;
        }
        
        .report-form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        
        .report-form input, .report-form select {
            padding: 10px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
        }
        
        .report-form input:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .btn-generate {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 10px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            transition: transform 0.2s;
        }
        
        .btn-generate:hover {
            transform: translateY(-2px);
        }
        
        .results-section {
            padding: 30px;
            border-top: 1px solid #e0e0e0;
        }
        
        .results-header {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        
        .results-header h3 {
            color: #333;
            margin-bottom: 10px;
        }
        
        .results-header p {
            color: #666;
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
        }
        
        td {
            padding: 12px;
            border-bottom: 1px solid #e0e0e0;
        }
        
        tr:hover {
            background: #f8f9fa;
        }
        
        .no-results {
            text-align: center;
            padding: 40px;
            color: #666;
            background: #f8f9fa;
            border-radius: 10px;
        }
        
        .stats {
            display: inline-block;
            background: #28a745;
            color: white;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            margin-left: 10px;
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
            <h1>📊 Employee Reports</h1>
            <p>Generate custom reports based on various criteria</p>
        </div>
        
        <% if(request.getAttribute("errorMessage") != null) { %>
            <div class="error-msg">
                ✗ <%= request.getAttribute("errorMessage") %>
            </div>
        <% } %>
        
        <div class="reports-container">
            <!-- Report 1: Names starting with specific letter -->
            <div class="report-card">
                <h3>📝 Employees by Name Initial</h3>
                <form action="ReportServlet" method="post" class="report-form">
                    <input type="hidden" name="reportType" value="nameStart">
                    <input type="text" name="letter" maxlength="1" placeholder="Enter a letter (e.g., J)" 
                           pattern="[A-Za-z]" title="Please enter a single letter" required>
                    <button type="submit" class="btn-generate">Generate Report</button>
                </form>
            </div>
            
            <!-- Report 2: Years of service -->
            <div class="report-card">
                <h3>⏰ Employees by Service Years</h3>
                <form action="ReportServlet" method="post" class="report-form">
                    <input type="hidden" name="reportType" value="serviceYears">
                    <input type="number" name="years" min="0" placeholder="Minimum years of service" required>
                    <button type="submit" class="btn-generate">Generate Report</button>
                </form>
            </div>
            
            <!-- Report 3: Salary threshold -->
            <div class="report-card">
                <h3>💰 Employees by Salary</h3>
                <form action="ReportServlet" method="post" class="report-form">
                    <input type="hidden" name="reportType" value="minSalary">
                    <input type="number" step="0.01" name="salary" min="0" placeholder="Minimum salary amount" required>
                    <button type="submit" class="btn-generate">Generate Report</button>
                </form>
            </div>
        </div>
        
        <% 
            String reportTitle = (String) request.getAttribute("reportTitle");
            List<Employee> employees = (List<Employee>) request.getAttribute("employees");
            String criteria = (String) request.getAttribute("criteria");
            
            if(reportTitle != null && employees != null) {
        %>
            <div class="results-section">
                <div class="results-header">
                    <h3><%= reportTitle %> <span class="stats"><%= employees.size() %> employees found</span></h3>
                    <p>Criteria: <%= criteria %></p>
                </div>
                
                <% if(!employees.isEmpty()) { %>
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
                <% } else { %>
                    <div class="no-results">
                        <p>😕 No employees found matching the criteria.</p>
                        <p style="margin-top: 10px;">Try adjusting your search parameters.</p>
                    </div>
                <% } %>
            </div>
        <% } %>
        
        <a href="index.jsp" class="btn-back">← Back to Home</a>
    </div>
</body>
</html>