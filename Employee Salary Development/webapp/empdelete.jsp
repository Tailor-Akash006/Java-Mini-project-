<%-- empdelete.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Employee" %>
<%@ page import="com.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Employee</title>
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
            max-width: 700px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
        }
        
        .header {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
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
        
        input {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        
        input:focus {
            outline: none;
            border-color: #dc3545;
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
        
        .warning {
            background: #fff3cd;
            color: #856404;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #ffc107;
        }
        
        .btn-delete {
            background: #dc3545;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            width: 100%;
            transition: transform 0.2s;
        }
        
        .btn-delete:hover {
            transform: translateY(-2px);
            background: #c82333;
        }
        
        .btn-back {
            display: inline-block;
            margin-top: 15px;
            text-align: center;
            width: 100%;
            padding: 12px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: background 0.3s;
        }
        
        .btn-back:hover {
            background: #5a6268;
        }
        
        .employee-card {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
        }
        
        .employee-card h3 {
            color: #dc3545;
            margin-bottom: 15px;
        }
        
        .employee-detail {
            padding: 8px 0;
            border-bottom: 1px solid #dee2e6;
            display: flex;
        }
        
        .employee-detail strong {
            width: 130px;
            color: #555;
        }
        
        .employee-detail span {
            flex: 1;
            color: #333;
        }
        
        .employee-info {
            background: #e7f3ff;
            padding: 15px;
            border-radius: 8px;
            margin-top: 15px;
            margin-bottom: 15px;
            border-left: 4px solid #007bff;
            animation: fadeIn 0.3s;
        }
        
        .employee-info p {
            margin: 8px 0;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .loading {
            text-align: center;
            padding: 10px;
            color: #007bff;
        }
        
        .spinner {
            display: inline-block;
            width: 16px;
            height: 16px;
            border: 2px solid #f3f3f3;
            border-top: 2px solid #007bff;
            border-radius: 50%;
            animation: spin 0.5s linear infinite;
            margin-right: 8px;
        }
        
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        
        .available-numbers {
            margin-top: 20px;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 10px;
        }
        
        .numbers-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 10px;
        }
        
        .number-badge {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
            padding: 8px 15px;
            border-radius: 20px;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
            transition: all 0.2s;
            border: none;
        }
        
        .number-badge:hover {
            transform: scale(1.05);
            background: linear-gradient(135deg, #218838 0%, #1aa179 100%);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🗑️ Delete Employee</h1>
            <p>Enter employee number or click on any badge below</p>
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
            
            <% 
                Employee deletedEmp = (Employee) request.getAttribute("deletedEmployee");
                if(deletedEmp != null) {
            %>
                <div class="warning">
                    ⚠️ The following employee has been successfully deleted from the system.
                </div>
                <div class="employee-card">
                    <h3>Deleted Employee Details:</h3>
                    <div class="employee-detail">
                        <strong>Employee Number:</strong> <span><%= deletedEmp.getEmpno() %></span>
                    </div>
                    <div class="employee-detail">
                        <strong>Name:</strong> <span><%= deletedEmp.getEmpName() %></span>
                    </div>
                    <div class="employee-detail">
                        <strong>Date of Joining:</strong> <span><%= deletedEmp.getDojFormatted() %></span>
                    </div>
                    <div class="employee-detail">
                        <strong>Gender:</strong> <span><%= deletedEmp.getGender() %></span>
                    </div>
                    <div class="employee-detail">
                        <strong>Basic Salary:</strong> <span>$<%= String.format("%,.2f", deletedEmp.getBsalary()) %></span>
                    </div>
                </div>
            <% } %>
            
            <form action="DeleteEmployeeServlet" method="post" id="deleteForm">
                <div class="form-group">
                    <label>Employee Number to Delete *</label>
                    <input type="number" name="empno" id="empno" placeholder="Enter employee number (e.g., 1, 2, 3...)" required autocomplete="off">
                </div>
                
                <!-- Employee Info will be shown here immediately when number is entered -->
                <div id="employeeInfo" style="display: none;"></div>
                
                <div class="warning">
                    ⚠️ Warning: This action cannot be undone. Please confirm before proceeding.
                </div>
                
                <button type="submit" class="btn-delete" id="deleteBtn">Delete Employee</button>
                <a href="index.jsp" class="btn-back">← Back to Home</a>
            </form>
            
            <!-- Available Employee Numbers Section -->
            <div class="available-numbers">
                <strong>📋 Available Employee Numbers (Click to select):</strong>
                <div class="numbers-grid" id="numbersGrid">
                    <%
                        EmployeeDAO dao = new EmployeeDAO();
                        List<Employee> empList = dao.getAllEmployees();
                        if(empList != null && !empList.isEmpty()) {
                            for(Employee emp : empList) {
                    %>
                                <button type="button" class="number-badge" onclick="selectEmployee(<%= emp.getEmpno() %>)">
                                    🏷️ <%= emp.getEmpno() %> - <%= emp.getEmpName() %>
                                </button>
                    <%
                            }
                        } else {
                    %>
                                <span style="color: #999;">No employees found</span>
                    <%
                        }
                    %>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        const empnoInput = document.getElementById('empno');
        const employeeInfoDiv = document.getElementById('employeeInfo');
        const deleteForm = document.getElementById('deleteForm');
        let currentEmployee = null;
        
        // Function to select employee from badge
        function selectEmployee(empno) {
            empnoInput.value = empno;
            fetchEmployeeDetailsImmediately(empno);
        }
        
        // Fetch employee details IMMEDIATELY when number is entered
        function fetchEmployeeDetailsImmediately(empno) {
            // Show loading
            employeeInfoDiv.style.display = 'block';
            employeeInfoDiv.innerHTML = '<div class="loading"><div class="spinner"></div> Loading employee details...</div>';
            
            // Use fetch API or XMLHttpRequest
            const xhr = new XMLHttpRequest();
            xhr.open('GET', 'GetEmployeeDetailsServlet?empno=' + empno, true);
            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        try {
                            const response = JSON.parse(xhr.responseText);
                            if (response.success) {
                                currentEmployee = response.employee;
                                employeeInfoDiv.innerHTML = `
                                    <div class="employee-info">
                                        <p><strong>📋 Employee Found - Ready for Deletion:</strong></p>
                                        <p><strong>🆔 ID:</strong> ${currentEmployee.empno}</p>
                                        <p><strong>👤 Name:</strong> ${currentEmployee.empName}</p>
                                        <p><strong>📅 Date of Joining:</strong> ${currentEmployee.doj}</p>
                                        <p><strong>⚥ Gender:</strong> ${currentEmployee.gender}</p>
                                        <p><strong>💰 Salary:</strong> $${parseFloat(currentEmployee.bsalary).toLocaleString('en-US', {minimumFractionDigits: 2})}</p>
                                    </div>
                                `;
                            } else {
                                currentEmployee = null;
                                employeeInfoDiv.innerHTML = `
                                    <div class="warning" style="margin-top: 0;">
                                        ❌ ${response.message || 'Employee not found with ID: ' + empno}
                                    </div>
                                `;
                            }
                        } catch(e) {
                            console.error('Error parsing response:', e);
                            employeeInfoDiv.innerHTML = `<div class="warning" style="margin-top: 0;">❌ Error loading employee details</div>`;
                        }
                    } else {
                        employeeInfoDiv.innerHTML = `<div class="warning" style="margin-top: 0;">❌ Network error. Please try again.</div>`;
                    }
                }
            };
            xhr.send();
        }
        
        // Trigger fetch on input change
        empnoInput.addEventListener('input', function() {
            const empno = this.value;
            if (empno && empno.trim() !== '') {
                fetchEmployeeDetailsImmediately(empno);
            } else {
                employeeInfoDiv.style.display = 'none';
                currentEmployee = null;
            }
        });
        
        // Also trigger on Enter key
        empnoInput.addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                e.preventDefault();
                const empno = this.value;
                if (empno && empno.trim() !== '') {
                    fetchEmployeeDetailsImmediately(empno);
                }
            }
        });
        
        // Show custom confirmation dialog with employee details
        deleteForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            const empno = empnoInput.value;
            
            if (!empno || empno.trim() === '') {
                alert('❌ Please enter an Employee Number');
                return;
            }
            
            if (!currentEmployee) {
                alert('❌ Please wait while we fetch employee details...\n\nIf this persists, please check if the employee number exists.');
                return;
            }
            
            // Custom confirmation message showing employee number and name
            const confirmMessage = '⚠️⚠️ PERMANENT DELETION ⚠️⚠️\n\n' +
                'Are you absolutely sure you want to delete the following employee?\n\n' +
                '┌─────────────────────────────────────┐\n' +
                '│  🆔 Employee ID: ' + currentEmployee.empno + '\n' +
                '│  👤 Name: ' + currentEmployee.empName + '\n' +
                '│  ⚥ Gender: ' + currentEmployee.gender + '\n' +
                '│  💰 Salary: $' + parseFloat(currentEmployee.bsalary).toLocaleString('en-US', {minimumFractionDigits: 2}) + '\n' +
                '└─────────────────────────────────────┘\n\n' +
                '⚠️ THIS ACTION CANNOT BE UNDONE! ⚠️\n\n' +
                'Click OK to permanently delete this employee from the database.';
            
            if (confirm(confirmMessage)) {
                // Submit the form
                deleteForm.submit();
            }
        });
        
        // Auto-focus on input
        window.addEventListener('DOMContentLoaded', function() {
            empnoInput.focus();
        });
    </script>
</body>
</html>