// src/com/servlet/UpdateEmployeeServlet.java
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

@WebServlet("/UpdateEmployeeServlet")
public class UpdateEmployeeServlet extends HttpServlet {
    private EmployeeDAO employeeDAO;
    
    public void init() {
        employeeDAO = new EmployeeDAO();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String empnoStr = request.getParameter("empno");
        if(empnoStr != null && !empnoStr.trim().isEmpty()) {
            try {
                int empno = Integer.parseInt(empnoStr);
                Employee emp = employeeDAO.getEmployeeById(empno);
                if(emp != null) {
                    request.setAttribute("employee", emp);
                } else {
                    request.setAttribute("errorMessage", "Employee not found!");
                }
            } catch(NumberFormatException e) {
                request.setAttribute("errorMessage", "Invalid Employee Number");
            }
        }
        request.getRequestDispatcher("empupdate.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String empnoStr = request.getParameter("empno");
        String empName = request.getParameter("empName");
        String dojStr = request.getParameter("doj");
        String gender = request.getParameter("gender");
        String bsalaryStr = request.getParameter("bsalary");
        
        boolean hasError = false;
        
        if(empnoStr == null || empnoStr.trim().isEmpty()) {
            request.setAttribute("empnoError", "Employee Number is required");
            hasError = true;
        }
        
        if(empName == null || empName.trim().isEmpty()) {
            request.setAttribute("empNameError", "Employee Name is required");
            hasError = true;
        } else if(!empName.matches("[a-zA-Z\\s]+")) {
            request.setAttribute("empNameError", "Name should contain only letters and spaces");
            hasError = true;
        }
        
        if(dojStr == null || dojStr.trim().isEmpty()) {
            request.setAttribute("dojError", "Date of Joining is required");
            hasError = true;
        }
        
        if(gender == null || gender.isEmpty()) {
            request.setAttribute("genderError", "Gender is required");
            hasError = true;
        }
        
        double bsalary = 0;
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
            request.getRequestDispatcher("empupdate.jsp").forward(request, response);
            return;
        }
        
        try {
            int empno = Integer.parseInt(empnoStr);
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date doj = sdf.parse(dojStr);
            
            Employee employee = new Employee(empno, empName, doj, gender, bsalary);
            
            if(employeeDAO.updateEmployee(employee)) {
                request.setAttribute("successMessage", "Employee updated successfully!");
                request.setAttribute("employee", employee);
            } else {
                request.setAttribute("errorMessage", "Failed to update employee");
            }
        } catch(Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }
        
        request.getRequestDispatcher("empupdate.jsp").forward(request, response);
    }
}