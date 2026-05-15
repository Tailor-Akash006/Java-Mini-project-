// src/com/servlet/AddEmployeeServlet.java
package com.servlet;

import com.dao.EmployeeDAO;
import com.model.Employee;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddEmployeeServlet")
public class AddEmployeeServlet extends HttpServlet {
    private EmployeeDAO employeeDAO;
    
    public void init() {
        employeeDAO = new EmployeeDAO();
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Get parameters (NO empno parameter - auto-generated)
        String empName = request.getParameter("empName");
        String dojStr = request.getParameter("doj");
        String gender = request.getParameter("gender");
        String bsalaryStr = request.getParameter("bsalary");
        
        // Validation
        boolean hasError = false;
        double bsalary = 0;
        
        // Validate Employee Name
        if(empName == null || empName.trim().isEmpty()) {
            request.setAttribute("empNameError", "Employee Name is required");
            hasError = true;
        } else if(!empName.matches("[a-zA-Z\\s]+")) {
            request.setAttribute("empNameError", "Name should contain only letters and spaces");
            hasError = true;
        }
        
        // Validate Date of Joining
        if(dojStr == null || dojStr.trim().isEmpty()) {
            request.setAttribute("dojError", "Date of Joining is required");
            hasError = true;
        }
        
        // Validate Gender
        if(gender == null || gender.isEmpty()) {
            request.setAttribute("genderError", "Gender is required");
            hasError = true;
        }
        
        // Validate Basic Salary
        if(bsalaryStr == null || bsalaryStr.trim().isEmpty()) {
            request.setAttribute("bsalaryError", "Basic Salary is required");
            hasError = true;
        } else {
            try {
                bsalary = Double.parseDouble(bsalaryStr);
                if(bsalary <= 0) {
                    request.setAttribute("bsalaryError", "Salary must be positive");
                    hasError = true;
                }
            } catch(NumberFormatException e) {
                request.setAttribute("bsalaryError", "Invalid Salary amount");
                hasError = true;
            }
        }
        
        if(hasError) {
            request.getRequestDispatcher("empadd.jsp").forward(request, response);
            return;
        }
        
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date doj = sdf.parse(dojStr);
            
            // Create Employee WITHOUT empno
            Employee employee = new Employee(empName, doj, gender, bsalary);
            
            // Add employee and get auto-generated ID
            int generatedId = employeeDAO.addEmployee(employee);
            
            if(generatedId > 0) {
                request.setAttribute("successMessage", "Employee added successfully! Employee ID: " + generatedId);
                request.setAttribute("employee", employee);
            } else {
                request.setAttribute("errorMessage", "Failed to add employee. Please try again.");
            }
        } catch(Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            e.printStackTrace();
        }
        
        request.getRequestDispatcher("empadd.jsp").forward(request, response);
    }
}