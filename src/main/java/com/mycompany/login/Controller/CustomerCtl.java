/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.login.Controller;

import com.mycompany.login.DAO.CustomerDAO;
import com.mycompany.login.Model.Customer;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

/**
 *
 * @author GIAP
 */
@WebServlet(urlPatterns = {"/customer/login", "/customer/login-submit"})
public class CustomerCtl extends HttpServlet {
    private CustomerDAO cusDAO;
    
    @Override
    public void init() {
        try {
            cusDAO = new CustomerDAO();
        } catch (ClassNotFoundException ex) {
            System.getLogger(CustomerCtl.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/customer/login" -> forward(req, resp, "/views/auth/customer/LoginScr.jsp");
                
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String path = req.getServletPath();
            switch (path) {
                case "/customer/login-submit" -> handleLogin(req, resp);
                    
            }
        } catch (SQLException ex) {
            System.getLogger(CustomerCtl.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }
    
    private void handleLogin(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException, SQLException {
        String phone = req.getParameter("phone");
        String password = req.getParameter("password");
        
        Customer c = cusDAO.login(phone, password);
        if(c != null) {
            HttpSession session = req.getSession();
            session.setAttribute("customer", c);
            resp.sendRedirect(req.getContextPath() + "/views/customer/Home.jsp");
            
        }
    }
    
    private void forward(HttpServletRequest req, HttpServletResponse resp, String path) throws ServletException, IOException {
        RequestDispatcher rd = req.getRequestDispatcher(path);
        rd.forward(req, resp);
    }
        
}
