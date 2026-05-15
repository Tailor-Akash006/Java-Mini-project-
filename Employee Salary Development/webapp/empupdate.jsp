<%-- empupdate.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Employee" %>
<%@ page import="com.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Employee</title>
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
        
        input[readonly] {
            background-color: #f5f5f5;
            cursor: not-allowed;
            border-color: #ddd;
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
        
        /* Search Section Styles */
        .search-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 25px;
        }
        
        .search-wrapper {
            position: relative;
        }
        
        .search-form {
            display: flex;
            gap: 10px;
        }
        
        .search-form input {
            flex: 1;
        }
        
        .btn-search {
            background: #28a745;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s;
        }
        
        .btn-search:hover {
            background: #218838;
        }
        
        /* Suggestions Dropdown */
        .suggestions-dropdown {
            position: absolute;
            top: 100%;
            left: 0;
            right: 0;
            background: white;
            border: 2px solid #667eea;
            border-top: none;
            border-radius: 0 0 8px 8px;
            max-height: 250px;
            overflow-y: auto;
            z-index: 1000;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            display: none;
        }
        
        .suggestion-item {
            padding: 12px 15px;
            cursor: pointer;
            transition: background 0.2s;
            border-bottom: 1px solid #f0f0f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .suggestion-item:hover {
            background: linear-gradient(135deg, #667eea20 0%, #764ba220 100%);
        }
        
        .suggestion-number {
            font-weight: bold;
            color: #667eea;
            font-size: 16px;
        }
        
        .suggestion-name {
            color: #666;
            font-size: 14px;
        }
        
        .suggestion-badge {
            background: #28a745;
            color: white;
            padding: 2px 8px;
            border-radius: 12px;
            font-size: 10px;
        }
        
        /* Registered Numbers Grid */
        .registered-numbers {
            margin-top: 15px;
            padding: 10px;
            background: white;
            border-radius: 8px;
            border: 1px solid #e0e0e0;
        }
        
        .registered-title {
            font-size: 12px;
            color: #666;
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .numbers-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }
        
        .number-badge {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 6px 14px;
            border-radius: 20px;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
            transition: transform 0.2s;
        }
        
        .number-badge:hover {
            transform: scale(1.05);
            background: linear-gradient(135deg, #5a67d8 0%, #6b46a0 100%);
        }
        
        .info-card {
            background: rgba(231, 243, 255, 0.9);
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
        
        .auto-id-badge {
            display: inline-block;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.85em;
            margin-top: 5px;
        }
        
        .loading-spinner {
            display: inline-block;
            width: 16px;
            height: 16px;
            border: 2px solid #f3f3f3;
            border-top: 2px solid #667eea;
            border-radius: 50%;
            animation: spin 0.5s linear infinite;
            margin-left: 10px;
        }
        
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>✏️ Update Employee</h1>
            <p>Click on any employee number to update their information</p>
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
            
            <div class="search-section">
                <div class="search-wrapper">
                    <form action="UpdateEmployeeServlet" method="get" class="search-form" id="searchForm">
                        <input type="number" 
                               name="empno" 
                               id="empnoSearch" 
                               placeholder="Click here or type Employee Number to search..." 
                               autocomplete="off"
                               onkeyup="showSuggestions(this.value)"
                               onfocus="showAllSuggestions()">
                        <button type="submit" class="btn-search">🔍 Search Employee</button>
                    </form>
                    <div id="suggestionsDropdown" class="suggestions-dropdown"></div>
                </div>
                
                <!-- Display all registered employee numbers -->
                <div class="registered-numbers">
                    <div class="registered-title">
                        <span>📌 Click on any Employee Number to update:</span>
                        <span style="font-size: 11px;"><% 
                            EmployeeDAO dao = new EmployeeDAO();
                            List<Employee> empList = dao.getAllEmployees();
                            if(empList != null) { 
                        %> Total: <%= empList.size() %> employees <% } %></span>
                    </div>
                    <div class="numbers-grid" id="numbersGrid">
                        <%
                            List<Employee> employees = dao.getAllEmployees();
                            if(employees != null && !employees.isEmpty()) {
                                for(Employee emp : employees) {
                        %>
                                    <div class="number-badge" onclick="searchEmployee(<%= emp.getEmpno() %>)">
                                        <%= emp.getEmpno() %>
                                    </div>
                        <%
                                }
                            } else {
                        %>
                                <span style="color: #999;">No employees found. Please add employees first.</span>
                        <%
                            }
                        %>
                    </div>
                </div>
            </div>
            
            <% 
                Employee emp = (Employee) request.getAttribute("employee");
                if(emp != null) {
            %>
                <form action="UpdateEmployeeServlet" method="post">
                    <div class="form-group">
                        <label>Employee ID (Auto-generated - Read Only)</label>
                        <input type="number" name="empno" value="<%= emp.getEmpno() %>" readonly>
                        <div class="auto-id-badge">🔑 Employee ID (Cannot be changed)</div>
                    </div>
                    
                    <div class="form-group">
                        <label>Employee Name *</label>
                        <input type="text" name="empName" value="<%= emp.getEmpName() %>" required>
                        <% if(request.getAttribute("empNameError") != null) { %>
                            <span class="error"><%= request.getAttribute("empNameError") %></span>
                        <% } %>
                    </div>
                    
                    <div class="form-group">
                        <label>Date of Joining *</label>
                        <input type="date" name="doj" value="<%= emp.getDojFormatted() %>" required>
                        <% if(request.getAttribute("dojError") != null) { %>
                            <span class="error"><%= request.getAttribute("dojError") %></span>
                        <% } %>
                    </div>
                    
                    <div class="form-group">
                        <label>Gender *</label>
                        <select name="gender" required>
                            <option value="Male" <%= emp.getGender().equals("Male") ? "selected" : "" %>>Male</option>
                            <option value="Female" <%= emp.getGender().equals("Female") ? "selected" : "" %>>Female</option>
                            <option value="Other" <%= emp.getGender().equals("Other") ? "selected" : "" %>>Other</option>
                        </select>
                        <% if(request.getAttribute("genderError") != null) { %>
                            <span class="error"><%= request.getAttribute("genderError") %></span>
                        <% } %>
                    </div>
                    
                    <div class="form-group">
                        <label>Basic Salary *</label>
                        <input type="number" step="0.01" name="bsalary" value="<%= emp.getBsalary() %>" required>
                        <% if(request.getAttribute("bsalaryError") != null) { %>
                            <span class="error"><%= request.getAttribute("bsalaryError") %></span>
                        <% } %>
                    </div>
                    
                    <button type="submit" class="btn-submit">💾 Update Employee</button>
                </form>
            <% } else if(request.getParameter("empno") != null && request.getAttribute("employee") == null) { %>
                <div class="error-msg">
                    ✗ No employee found with ID: <%= request.getParameter("empno") %>
                </div>
            <% } %>
            
            <a href="index.jsp" class="btn-back">← Back to Home</a>
            
            <div class="info-card">
                <h4>ℹ️ How to Update Employee:</h4>
                <p>• <strong>Click on any number</strong> in the "Registered Employee Numbers" section above<br>
                   • <strong>Type in the search box</strong> to find specific employee numbers<br>
                   • <strong>Select from suggestions</strong> that appear while typing<br>
                   • Employee ID is <strong>read-only</strong> and cannot be modified<br>
                   • All other fields can be updated</p>
            </div>
        </div>
    </div>
    
    <script>
        let allEmployees = [];
        
        // Fetch all employees for suggestions
        function fetchAllEmployees() {
            return new Promise((resolve, reject) => {
                const xhr = new XMLHttpRequest();
                xhr.open('GET', 'GetAllEmployeesServlet', true);
                xhr.onreadystatechange = function() {
                    if (xhr.readyState === 4) {
                        if (xhr.status === 200) {
                            const data = JSON.parse(xhr.responseText);
                            resolve(data);
                        } else {
                            reject('Failed to fetch employees');
                        }
                    }
                };
                xhr.send();
            });
        }
        
        // Show all suggestions when search box is clicked
        async function showAllSuggestions() {
            const searchValue = document.getElementById('empnoSearch').value;
            showSuggestions(searchValue);
        }
        
        // Show suggestions based on input
        async function showSuggestions(value) {
            const dropdown = document.getElementById('suggestionsDropdown');
            
            try {
                const data = await fetchAllEmployees();
                allEmployees = data;
                
                let filteredEmployees = allEmployees;
                
                if (value && value.trim() !== '') {
                    filteredEmployees = allEmployees.filter(emp => 
                        emp.empno.toString().includes(value) || 
                        emp.empName.toLowerCase().includes(value.toLowerCase())
                    );
                }
                
                if (filteredEmployees.length > 0) {
                    dropdown.innerHTML = '';
                    filteredEmployees.forEach(emp => {
                        const item = document.createElement('div');
                        item.className = 'suggestion-item';
                        item.innerHTML = `
                            <div>
                                <span class="suggestion-number">🏷️ ${emp.empno}</span>
                                <span class="suggestion-name"> - ${emp.empName}</span>
                            </div>
                            <span class="suggestion-badge">Click to select</span>
                        `;
                        item.onclick = () => {
                            document.getElementById('empnoSearch').value = emp.empno;
                            dropdown.style.display = 'none';
                            searchEmployee(emp.empno);
                        };
                        dropdown.appendChild(item);
                    });
                    dropdown.style.display = 'block';
                } else {
                    dropdown.innerHTML = '<div class="suggestion-item" style="justify-content: center; color: #999;">No matching employees found</div>';
                    dropdown.style.display = 'block';
                    setTimeout(() => {
                        dropdown.style.display = 'none';
                    }, 1500);
                }
            } catch (error) {
                console.error('Error fetching employees:', error);
            }
        }
        
        // Search employee by number
        function searchEmployee(empno) {
            window.location.href = 'UpdateEmployeeServlet?empno=' + empno;
        }
        
        // Hide suggestions when clicking outside
        document.addEventListener('click', function(e) {
            const wrapper = document.querySelector('.search-wrapper');
            if (!wrapper.contains(e.target)) {
                document.getElementById('suggestionsDropdown').style.display = 'none';
            }
        });
        
        // Search on Enter key
        document.getElementById('empnoSearch').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                document.getElementById('searchForm').submit();
            }
        });
        
        // Preload employees on page load
        window.addEventListener('DOMContentLoaded', function() {
            fetchAllEmployees().then(data => {
                allEmployees = data;
            });
        });
    </script>
</body>
</html>