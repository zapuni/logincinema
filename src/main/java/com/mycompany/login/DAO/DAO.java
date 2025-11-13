/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.login.DAO;

import java.sql.*;

/**
 *
 * @author GIAP
 */
public class DAO {
    protected Connection con;
    
    public DAO(){
        String url = "jdbc:mysql://localhost:3306/cinema2";
        String user = "root";
        String password = "Meobeo123@";
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, password);
        }
        catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Cannot initialize database connection", e);
        }
    } 
}
