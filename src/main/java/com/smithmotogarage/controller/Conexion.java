

package com.smithmotogarage.controller;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    private static final String URL = System.getenv("DB_URL");
    private static final String USER = System.getenv("DB_USER");
    private static final String PASSWORD = System.getenv("DB_PASSWORD");

    public static Connection conectar() throws SQLException {

        if (URL == null || USER == null || PASSWORD == null) {
            throw new SQLException(
                "Faltan las variables de entorno de la base de datos"
            );
        }

        try {
            Class.forName("org.postgresql.Driver");

            Connection conexion =
                DriverManager.getConnection(URL, USER, PASSWORD);

            System.out.println("Conexion exitosa con Supabase");

            return conexion;

        } catch (ClassNotFoundException e) {
            throw new SQLException(
                "No se encontro el controlador PostgreSQL", e
            );
        }
    }
}
