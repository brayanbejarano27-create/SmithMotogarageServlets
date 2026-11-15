
package com.smithmotogarage.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Types;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/motocicletas")
public class MotocicletaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        String accion = request.getParameter("accion");

        // Cargar formulario y clientes
        if ("nuevo".equals(accion)) {

            String sql = "SELECT id_cliente, nombre FROM cliente ORDER BY nombre";

            List<Map<String, Object>> clientes = new ArrayList<>();

            try (Connection conexion = Conexion.conectar();
                 PreparedStatement consulta = conexion.prepareStatement(sql);
                 ResultSet resultado = consulta.executeQuery()) {

                while (resultado.next()) {
                    Map<String, Object> cliente = new HashMap<>();

                    cliente.put("id_cliente", resultado.getLong("id_cliente"));
                    cliente.put("nombre", resultado.getString("nombre"));

                    clientes.add(cliente);
                }

                request.setAttribute("clientes", clientes);

                request.getRequestDispatcher(
                    "/formulario-motocicleta.jsp"
                ).forward(request, response);

            } catch (Exception e) {
                throw new ServletException(
                    "Error al cargar los clientes: " + e.getMessage(), e);
            }

            return;
        }

        // Consultar motocicletas

// Editar motocicleta: cargar datos actuales
if ("editar".equals(accion)) {

    long id = Long.parseLong(request.getParameter("id"));

    String sqlMoto = "SELECT id_motocicleta, placa, marca, modelo, "
            + "cilindraje, \"año\", id_cliente "
            + "FROM motocicleta WHERE id_motocicleta = ?";

    String sqlClientes = "SELECT id_cliente, nombre "
            + "FROM cliente ORDER BY nombre";

    try (Connection conexion = Conexion.conectar()) {

        Map<String, Object> moto = new HashMap<>();

        try (PreparedStatement consulta = conexion.prepareStatement(sqlMoto)) {

            consulta.setLong(1, id);

            try (ResultSet resultado = consulta.executeQuery()) {

                if (!resultado.next()) {
                    response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Motocicleta no encontrada"
                    );
                    return;
                }

                moto.put("id_motocicleta", resultado.getLong("id_motocicleta"));
                moto.put("placa", resultado.getString("placa"));
                moto.put("marca", resultado.getString("marca"));
                moto.put("modelo", resultado.getString("modelo"));
                moto.put("cilindraje", resultado.getObject("cilindraje"));
                moto.put("anio", resultado.getObject("año"));
                moto.put("id_cliente", resultado.getLong("id_cliente"));
            }
        }

        List<Map<String, Object>> clientes = new ArrayList<>();

        try (PreparedStatement consulta = conexion.prepareStatement(sqlClientes);
             ResultSet resultado = consulta.executeQuery()) {

            while (resultado.next()) {
                Map<String, Object> cliente = new HashMap<>();

                cliente.put("id_cliente", resultado.getLong("id_cliente"));
                cliente.put("nombre", resultado.getString("nombre"));

                clientes.add(cliente);
            }
        }

        request.setAttribute("motocicleta", moto);
        request.setAttribute("clientes", clientes);

        request.getRequestDispatcher(
            "/formulario-motocicleta.jsp"
        ).forward(request, response);

    } catch (Exception e) {
        throw new ServletException(
            "Error al cargar motocicleta: " + e.getMessage(), e
        );
    }

    return;
}
        response.setContentType("text/html;charset=UTF-8");

        String sql = "SELECT id_motocicleta, placa, marca, modelo FROM motocicleta";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement consulta = conexion.prepareStatement(sql);
             ResultSet resultado = consulta.executeQuery()) {

            var salida = response.getWriter();

            salida.println("<html><head><title>Smith Motogarage</title>");
            salida.println("<style>");
            salida.println("body{font-family:Arial;background:#1B1B1B;color:white;padding:30px;}");
            salida.println("h1{color:#F28C00;}");
            salida.println("table{width:100%;border-collapse:collapse;background:white;color:black;}");
            salida.println("th{background:#F28C00;color:black;}");
            salida.println("th,td{padding:12px;border:1px solid #ddd;text-align:left;}");
            salida.println("</style></head><body>");

            salida.println("<h1>SMITH MOTOGARAGE</h1>");
            salida.println("<h2>Gestión de motocicletas</h2>");
            salida.println("<a href='motocicletas?accion=nuevo'>Registrar motocicleta</a>");

            salida.println("<table><tr><th>ID</th><th>Placa</th><th>Marca</th><th>Modelo</th><th>Acciones</th></tr>");

            while (resultado.next()) {
                salida.println("<tr>");
                salida.println("<td>" + resultado.getLong("id_motocicleta") + "</td>");
                salida.println("<td>" + resultado.getString("placa") + "</td>");
                salida.println("<td>" + resultado.getString("marca") + "</td>");
                salida.println("<td>" + resultado.getString("modelo") + "</td>");
                salida.println("<td><a href='" + request.getContextPath()
        + "/motocicletas?accion=editar&id="
        + resultado.getLong("id_motocicleta")
        + "'>Editar</a></td>");
                salida.println("</tr>");
            }

            salida.println("</table></body></html>");

        } catch (Exception e) {
            response.getWriter().println(
                "Error al consultar motocicletas: " + e.getMessage());
        }
    }


@Override
protected void doPost(HttpServletRequest request,
                      HttpServletResponse response)
                      throws ServletException, IOException {

    request.setCharacterEncoding("UTF-8");

    String accion = request.getParameter("accion");

    String placa = request.getParameter("placa");
    String marca = request.getParameter("marca");
    String modelo = request.getParameter("modelo");

    String cilindrajeParam = request.getParameter("cilindraje");
    String anioParam = request.getParameter("anio");

    Integer cilindraje = (cilindrajeParam == null || cilindrajeParam.isBlank())
            ? null : Integer.valueOf(cilindrajeParam);

    Integer anio = (anioParam == null || anioParam.isBlank())
            ? null : Integer.valueOf(anioParam);

    long idCliente = Long.parseLong(request.getParameter("id_cliente"));

    String sql;

    if ("actualizar".equals(accion)) {

        long id = Long.parseLong(request.getParameter("id_motocicleta"));

        sql = "UPDATE motocicleta SET placa = ?, marca = ?, modelo = ?, "
                + "cilindraje = ?, \"año\" = ?, id_cliente = ? "
                + "WHERE id_motocicleta = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement consulta = conexion.prepareStatement(sql)) {

            consulta.setString(1, placa);
            consulta.setString(2, marca);
            consulta.setString(3, modelo);

            if (cilindraje == null) {
                consulta.setNull(4, Types.INTEGER);
            } else {
                consulta.setInt(4, cilindraje);
            }

            if (anio == null) {
                consulta.setNull(5, Types.INTEGER);
            } else {
                consulta.setInt(5, anio);
            }

            consulta.setLong(6, idCliente);
            consulta.setLong(7, id);

            consulta.executeUpdate();

        } catch (Exception e) {
            throw new ServletException(
                    "Error al actualizar motocicleta: " + e.getMessage(), e);
        }

    } else {

        sql = "INSERT INTO motocicleta "
                + "(placa, marca, modelo, cilindraje, \"año\", id_cliente) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement consulta = conexion.prepareStatement(sql)) {

            consulta.setString(1, placa);
            consulta.setString(2, marca);
            consulta.setString(3, modelo);

            if (cilindraje == null) {
                consulta.setNull(4, Types.INTEGER);
            } else {
                consulta.setInt(4, cilindraje);
            }

            if (anio == null) {
                consulta.setNull(5, Types.INTEGER);
            } else {
                consulta.setInt(5, anio);
            }

            consulta.setLong(6, idCliente);

            consulta.executeUpdate();

        } catch (Exception e) {
            throw new ServletException(
                    "Error al registrar motocicleta: " + e.getMessage(), e);
        }
    }

    response.sendRedirect(request.getContextPath() + "/motocicletas");
}

