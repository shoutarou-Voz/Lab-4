package com.example.lab4.dao;

import com.example.lab4.model.Employee;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDAO {

    private static final String INSERT_SQL =
            "INSERT INTO employees (emp_code, full_name, email) VALUES (?, ?, ?)";
    private static final String UPDATE_SQL =
            "UPDATE employees SET full_name = ?, email = ? WHERE emp_code = ?";
    private static final String DELETE_SQL =
            "DELETE FROM employees WHERE emp_code = ?";
    private static final String SELECT_BY_CODE_SQL =
            "SELECT emp_code, full_name, email FROM employees WHERE emp_code = ?";
    private static final String SELECT_ALL_SQL =
            "SELECT emp_code, full_name, email FROM employees ORDER BY emp_code";

    public List<Employee> findAll() {
        List<Employee> employees = new ArrayList<>();
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ALL_SQL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                employees.add(mapRow(rs));
            }
            return employees;
        } catch (SQLException e) {
            throw new RuntimeException("Find all employees failed: " + e.getMessage(), e);
        }
    }

    public Employee findByCode(String empCode) {
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_BY_CODE_SQL)) {
            ps.setString(1, empCode);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
            return null;
        } catch (SQLException e) {
            throw new RuntimeException("Find employee failed: " + e.getMessage(), e);
        }
    }

    public boolean insert(Employee employee) {
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(INSERT_SQL)) {
            ps.setString(1, employee.getEmpCode());
            ps.setString(2, employee.getFullName());
            ps.setString(3, employee.getEmail());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Insert employee failed: " + e.getMessage(), e);
        }
    }

    public boolean update(Employee employee) {
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(UPDATE_SQL)) {
            ps.setString(1, employee.getFullName());
            ps.setString(2, employee.getEmail());
            ps.setString(3, employee.getEmpCode());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Update employee failed: " + e.getMessage(), e);
        }
    }

    public boolean delete(String empCode) {
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(DELETE_SQL)) {
            ps.setString(1, empCode);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException("Delete employee failed: " + e.getMessage(), e);
        }
    }

    private Employee mapRow(ResultSet rs) throws SQLException {
        return new Employee(
                rs.getString("emp_code"),
                rs.getString("full_name"),
                rs.getString("email")
        );
    }
}
