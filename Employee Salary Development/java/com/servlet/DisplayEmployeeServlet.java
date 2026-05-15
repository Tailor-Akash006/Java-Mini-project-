// src/com/servlet/DisplayEmployeeServlet.java
package com.servlet;

import com.dao.EmployeeDAO;
import com.model.Employee;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DisplayEmployeeServlet")
public class DisplayEmployeeServlet extends HttpServlet {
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
        } else {
            List<Employee> employees = employeeDAO.getAllEmployees();
            request.setAttribute("employees", employees);
        }
        
        request.getRequestDispatcher("empdisplay.jsp").forward(request, response);
    }
}