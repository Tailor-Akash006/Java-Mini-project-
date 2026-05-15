// src/com/servlet/DeleteEmployeeServlet.java
package com.servlet;

import com.dao.EmployeeDAO;
import com.model.Employee;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteEmployeeServlet")
public class DeleteEmployeeServlet extends HttpServlet {
    private EmployeeDAO employeeDAO;
    
    public void init() {
        employeeDAO = new EmployeeDAO();
    }
    
    // Handle GET requests - for searching employee (when pressing Enter)
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String searchEmpno = request.getParameter("search");
        
        if(searchEmpno != null && !searchEmpno.trim().isEmpty()) {
            try {
                int empno = Integer.parseInt(searchEmpno);
                Employee emp = employeeDAO.getEmployeeById(empno);
                
                if(emp != null) {
                    request.setAttribute("employeeToDelete", emp);
                } else {
                    request.setAttribute("noEmployeeFound", "No employee found with ID: " + empno);
                }
            } catch(NumberFormatException e) {
                request.setAttribute("noEmployeeFound", "Invalid Employee Number format. Please enter a valid number.");
            }
        }
        
        request.getRequestDispatcher("empdelete.jsp").forward(request, response);
    }
    
    // Handle POST requests - for actual deletion
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String empnoStr = request.getParameter("empno");
        
        if(empnoStr == null || empnoStr.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Employee Number is required");
            request.getRequestDispatcher("empdelete.jsp").forward(request, response);
            return;
        }
        
        try {
            int empno = Integer.parseInt(empnoStr);
            Employee emp = employeeDAO.getEmployeeById(empno);
            
            if(emp != null) {
                if(employeeDAO.deleteEmployee(empno)) {
                    request.setAttribute("successMessage", "Employee deleted successfully!");
                    request.setAttribute("deletedEmployee", emp);
                } else {
                    request.setAttribute("errorMessage", "Failed to delete employee. Please try again.");
                }
            } else {
                request.setAttribute("errorMessage", "Employee not found with number: " + empno);
            }
        } catch(NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid Employee Number format");
        }
        
        request.getRequestDispatcher("empdelete.jsp").forward(request, response);
    }
}