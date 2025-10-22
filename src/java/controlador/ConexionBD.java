/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controlador;

import com.mysql.jdbc.*;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 *
 * @author zigas
 */
public class ConexionBD {
    private static ConexionBD instancia;
    private Connection conexion;
    private String url = "jdbc:mysql://localhost:3307/inventario";
    private String usuario = "root";
    private String clave = "";

    private ConexionBD() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            this.conexion = DriverManager.getConnection(url, usuario, clave);
        } catch (ClassNotFoundException ex) {
            throw new SQLException(ex);
        }
    }

    public static ConexionBD getInstance() throws SQLException {
        if (instancia == null) {
            instancia = new ConexionBD();
        } else if (instancia.getConnection().isClosed()) {
            instancia = new ConexionBD();
        }
        return instancia;
    }

    public Connection getConnection() {
        return conexion;
    }

    public void closeConnection() throws SQLException {
        if (conexion != null && !conexion.isClosed()) {
            conexion.close();
        }
    }
    
}
