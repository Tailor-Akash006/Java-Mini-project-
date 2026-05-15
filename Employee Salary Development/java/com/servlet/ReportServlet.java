// src/com/servlet/ReportServlet.java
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

@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet {
    private EmployeeDAO employeeDAO;
    
    public void init() {
        employeeDAO = new EmployeeDAO();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("reports.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String reportType = request.getParameter("reportType");
        List<Employee> employees = null;
        String reportTitle = "";
        String criteria = "";
        
        if("nameStart".equals(reportType)) {
            String letter = request.getParameter("letter");
            if(letter != null && !letter.trim().isEmpty() && letter.matches("[a-zA-Z]")) {
                employees = employeeDAO.getEmployeesByNameStart(letter);
                reportTitle = "Employees whose names start with '" + letter + "'";
                criteria = "Letter: " + letter;
            } else {
                request.setAttribute("errorMessage", "Please enter a valid letter (A-Z)");
                request.getRequestDispatcher("reports.jsp").forward(request, response);
                return;
            }
        } else if("serviceYears".equals(reportType)) {
            String yearsStr = request.getParameter("years");
            if(yearsStr != null && !yearsStr.trim().isEmpty()) {
                try {
                    int years = Integer.parseInt(yearsStr);
                    if(years >= 0) {
                        employees = employeeDAO.getEmployeesByServiceYears(years);
                        reportTitle = "Employees with " + years + " or more years of service";
                        criteria = "Minimum Years: " + years;
                    } else {
                        request.setAttribute("errorMessage", "Years must be a positive number");
                        request.getRequestDispatcher("reports.jsp").forward(request, response);
                        return;
                    }
                } catch(NumberFormatException e) {
                    request.setAttribute("errorMessage", "Invalid number format for years");
                    request.getRequestDispatcher("reports.jsp").forward(request, response);
                    return;
                }
            } else {
                request.setAttribute("errorMessage", "Please enter number of years");
                request.getRequestDispatcher("reports.jsp").forward(request, response);
                return;
            }
        } else if("minSalary".equals(reportType)) {
            String salaryStr = request.getParameter("salary");
            if(salaryStr != null && !salaryStr.trim().isEmpty()) {
                try {
                    double salary = Double.parseDouble(salaryStr);
                    if(salary >= 0) {
                        employees = employeeDAO.getEmployeesByMinSalary(salary);
                        reportTitle = "Employees earning more than $" + String.format("%,.2f", salary);
                        criteria = "Minimum Salary: $" + String.format("%,.2f", salary);
                    } else {
                        request.setAttribute("errorMessage", "Salary must be a positive number");
                        request.getRequestDispatcher("reports.jsp").forward(request, response);
                        return;
                    }
                } catch(NumberFormatException e) {
                    request.setAttribute("errorMessage", "Invalid salary amount");
                    request.getRequestDispatcher("reports.jsp").forward(request, response);
                    return;
                }
            } else {
                request.setAttribute("errorMessage", "Please enter salary amount");
                request.getRequestDispatcher("reports.jsp").forward(request, response);
                return;
            }
        }
        
        request.setAttribute("reportTitle", reportTitle);
        request.setAttribute("criteria", criteria);
        request.setAttribute("employees", employees);
        request.setAttribute("reportType", reportType);
        
        request.getRequestDispatcher("reports.jsp").forward(request, response);
    }
}