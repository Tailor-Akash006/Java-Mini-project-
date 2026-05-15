// src/com/dao/EmployeeDAO.java
package com.dao;

import com.model.Employee;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDAO {
    private static final String URL = "jdbc:mysql://localhost:3306/EmployeeDB?useSSL=false&serverTimezone=UTC";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "root123"; // CHANGE THIS TO YOUR MYSQL PASSWORD
    
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("MySQL JDBC Driver loaded successfully!");
        } catch (ClassNotFoundException e) {
            System.out.println("MySQL JDBC Driver not found!");
            e.printStackTrace();
        }
    }
    
    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
    
    // ==================== CREATE ====================
    // Add Employee with AUTO_INCREMENT
    public int addEmployee(Employee emp) {
        String sql = "INSERT INTO Employee (EmpName, DoJ, Gender, Bsalary) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setString(1, emp.getEmpName());
            pstmt.setDate(2, new java.sql.Date(emp.getDoj().getTime()));
            pstmt.setString(3, emp.getGender());
            pstmt.setDouble(4, emp.getBsalary());
            
            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet generatedKeys = pstmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        int generatedId = generatedKeys.getInt(1);
                        emp.setEmpno(generatedId);
                        return generatedId;
                    }
                }
            }
            return -1;
        } catch (SQLException e) {
            e.printStackTrace();
            return -1;
        }
    }
    
    // ==================== READ ====================
    // Get Employee by ID
    public Employee getEmployeeById(int empno) {
        String sql = "SELECT * FROM Employee WHERE Empno=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, empno);
            ResultSet rs = pstmt.executeQuery();
            
            if(rs.next()) {
                Employee emp = new Employee();
                emp.setEmpno(rs.getInt("Empno"));
                emp.setEmpName(rs.getString("EmpName"));
                emp.setDoj(rs.getDate("DoJ"));
                emp.setGender(rs.getString("Gender"));
                emp.setBsalary(rs.getDouble("Bsalary"));
                return emp;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Get All Employees
    public List<Employee> getAllEmployees() {
        List<Employee> employees = new ArrayList<>();
        String sql = "SELECT * FROM Employee ORDER BY Empno";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while(rs.next()) {
                Employee emp = new Employee();
                emp.setEmpno(rs.getInt("Empno"));
                emp.setEmpName(rs.getString("EmpName"));
                emp.setDoj(rs.getDate("DoJ"));
                emp.setGender(rs.getString("Gender"));
                emp.setBsalary(rs.getDouble("Bsalary"));
                employees.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return employees;
    }
    
    // Get Next Employee ID (for display)
    public int getNextEmployeeId() {
        String sql = "SELECT IFNULL(MAX(Empno), 0) + 1 FROM Employee";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if(rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 1;
    }
    
    // ==================== UPDATE ====================
    public boolean updateEmployee(Employee emp) {
        String sql = "UPDATE Employee SET EmpName=?, DoJ=?, Gender=?, Bsalary=? WHERE Empno=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, emp.getEmpName());
            pstmt.setDate(2, new java.sql.Date(emp.getDoj().getTime()));
            pstmt.setString(3, emp.getGender());
            pstmt.setDouble(4, emp.getBsalary());
            pstmt.setInt(5, emp.getEmpno());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // ==================== DELETE ====================
    public boolean deleteEmployee(int empno) {
        String sql = "DELETE FROM Employee WHERE Empno=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, empno);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // ==================== REPORT METHODS ====================
    
    // Report 1: Employees whose names start with a specific letter
    public List<Employee> getEmployeesByNameStart(String letter) {
        List<Employee> employees = new ArrayList<>();
        String sql = "SELECT * FROM Employee WHERE EmpName LIKE ? ORDER BY EmpName";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, letter + "%");
            ResultSet rs = pstmt.executeQuery();
            
            while(rs.next()) {
                Employee emp = new Employee();
                emp.setEmpno(rs.getInt("Empno"));
                emp.setEmpName(rs.getString("EmpName"));
                emp.setDoj(rs.getDate("DoJ"));
                emp.setGender(rs.getString("Gender"));
                emp.setBsalary(rs.getDouble("Bsalary"));
                employees.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return employees;
    }
    
    // Report 2: Employees with N or more years of service
    public List<Employee> getEmployeesByServiceYears(int years) {
        List<Employee> employees = new ArrayList<>();
        String sql = "SELECT * FROM Employee WHERE TIMESTAMPDIFF(YEAR, DoJ, CURDATE()) >= ? ORDER BY DoJ";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, years);
            ResultSet rs = pstmt.executeQuery();
            
            while(rs.next()) {
                Employee emp = new Employee();
                emp.setEmpno(rs.getInt("Empno"));
                emp.setEmpName(rs.getString("EmpName"));
                emp.setDoj(rs.getDate("DoJ"));
                emp.setGender(rs.getString("Gender"));
                emp.setBsalary(rs.getDouble("Bsalary"));
                employees.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return employees;
    }
    
    // Report 3: Employees earning more than a specified salary
    public List<Employee> getEmployeesByMinSalary(double salary) {
        List<Employee> employees = new ArrayList<>();
        String sql = "SELECT * FROM Employee WHERE Bsalary > ? ORDER BY Bsalary DESC";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDouble(1, salary);
            ResultSet rs = pstmt.executeQuery();
            
            while(rs.next()) {
                Employee emp = new Employee();
                emp.setEmpno(rs.getInt("Empno"));
                emp.setEmpName(rs.getString("EmpName"));
                emp.setDoj(rs.getDate("DoJ"));
                emp.setGender(rs.getString("Gender"));
                emp.setBsalary(rs.getDouble("Bsalary"));
                employees.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return employees;
    }
}