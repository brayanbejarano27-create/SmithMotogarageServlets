package com.smithmotogarage.controller;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class PruebaConexion {

    public static void main(String[] args) {

        String sql = "SELECT id_motocicleta, placa, marca, modelo FROM motocicleta";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement consulta = conexion.prepareStatement(sql);
             ResultSet resultado = consulta.executeQuery()) {

            System.out.println("MOTOCICLETAS REGISTRADAS EN SMITH MOTOGARAGE:");

            while (resultado.next()) {
                System.out.println(
                    resultado.getLong("id_motocicleta") + " | " +
                    resultado.getString("placa") + " | " +
                    resultado.getString("marca") + " | " +
                    resultado.getString("modelo")
                );
            }

        } catch (Exception e) {
            System.out.println("Error: " + e.getMessage());
        }
    }
}