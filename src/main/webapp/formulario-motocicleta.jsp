
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.util.Map" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar motocicleta | Smith Motogarage</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #1B1B1B;
            color: white;
            margin: 0;
            padding: 30px;
        }

        .contenedor {
            max-width: 650px;
            margin: 30px auto;
            background: #292929;
            padding: 30px;
            border-radius: 12px;
        }

        h1 {
            color: #F28C00;
            text-align: center;
        }

        p {
            text-align: center;
            color: #ccc;
        }

        label {
            display: block;
            margin-top: 18px;
            margin-bottom: 7px;
        }

        input, select {
            width: 100%;
            padding: 12px;
            border: 1px solid #555;
            border-radius: 6px;
            background: #fff;
            font-size: 15px;
        }

        button {
            width: 100%;
            margin-top: 25px;
            padding: 14px;
            background: #F28C00;
            color: #1B1B1B;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #ffad32;
        }
    </style>
</head>

<body>

<div class="contenedor">

    <h1>SMITH MOTOGARAGE</h1>
    <p>Registro de motocicletas</p>

    

<%
    Map<String, Object> moto =
        (Map<String, Object>) request.getAttribute("motocicleta");

    boolean editando = moto != null;
%>

<form action="<%=request.getContextPath()%>/motocicletas" method="post">

    <input type="hidden" name="accion"
           value="<%= editando ? "actualizar" : "crear" %>">

    <% if (editando) { %>
        <input type="hidden" name="id_motocicleta"
               value="<%= moto.get("id_motocicleta") %>">
    <% } %>

    <label>Placa</label>
    <input type="text" name="placa"
           value="<%= editando ? moto.get("placa") : "" %>"
           placeholder="Ejemplo: ABC123"
           maxlength="10" required>

    <label>Marca</label>
    <input type="text" name="marca"
           value="<%= editando ? moto.get("marca") : "" %>"
           placeholder="Ejemplo: Yamaha" required>

    <label>Modelo</label>
    <input type="text" name="modelo"
           value="<%= editando ? moto.get("modelo") : "" %>"
           placeholder="Ejemplo: MT-03" required>

    <label>Cilindraje</label>
    <input type="number" name="cilindraje"
           value="<%= editando && moto.get("cilindraje") != null ? moto.get("cilindraje") : "" %>"
           min="1" placeholder="Ejemplo: 300">

    <label>Año</label>
    <input type="number" name="anio"
           value="<%= editando && moto.get("anio") != null ? moto.get("anio") : "" %>"
           min="1900" max="2100" placeholder="Ejemplo: 2025">

    <label>Propietario</label>

    <select name="id_cliente" required>
        <option value="">Seleccione un cliente</option>

        <%
            List<Map<String, Object>> clientes =
                (List<Map<String, Object>>) request.getAttribute("clientes");

            if (clientes != null) {
                for (Map<String, Object> cliente : clientes) {
                    String seleccionado = "";

                    if (editando &&
                        String.valueOf(moto.get("id_cliente")).equals(
                            String.valueOf(cliente.get("id_cliente")))) {
                        seleccionado = "selected";
                    }
        %>

            <option value="<%= cliente.get("id_cliente") %>" <%= seleccionado %>>
                <%= cliente.get("nombre") %>
            </option>

        <%
                }
            }
        %>
    </select>

    <button type="submit">
        <%= editando ? "ACTUALIZAR MOTOCICLETA" : "REGISTRAR MOTOCICLETA" %>
    </button>

</form>

</div>

</body>
</html>
