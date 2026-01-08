package com.employee.registration.dao;

import com.employee.registration.entity.Employee;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

import java.util.List;

public class EmployeeDAO {
    private final SessionFactory sessionFactory;
    public EmployeeDAO() {
        this.sessionFactory = new Configuration()
                .configure("hibernate.cfg.xml")
                .addAnnotatedClass(Employee.class)
                .buildSessionFactory();
    }
    public void saveEmployee(Employee employee) {
        Session session = sessionFactory.openSession();
        try {
            session.beginTransaction();
            session.save(employee);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
    }
    public Employee findByLoginId(String loginId) {
        Session session = sessionFactory.openSession();
        try {
            return session.createQuery(
                    "FROM Employee WHERE loginId = :loginId", Employee.class)
                    .setParameter("loginId", loginId)
                    .uniqueResult();
        } finally {
            session.close();
        }
    }
    public List<Employee> getAllEmployees() {
        Session session = sessionFactory.openSession();
        try {
            return session.createQuery("FROM Employee", Employee.class)
                    .getResultList();
        } finally {
            session.close();
        }
    }
}
