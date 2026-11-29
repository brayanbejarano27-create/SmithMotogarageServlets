
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.util.Map" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Registrar motocicleta | Smith Motogarage</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Estilos propios -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/estilos.css">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            background: #1B1B1B;
            color: white;
            font-family: Arial, sans-serif;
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

        form button[type="submit"] {
            display: block;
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

        form button[type="submit"]:hover {
            background: #ffad32;
        }
    </style>
</head>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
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

    <label class="form-label">Placa</label>
<input type="text" class="form-control" name="placa"
       value="<%= editando ? moto.get("placa") : "" %>"
       placeholder="Ejemplo: ABC123"
       maxlength="10" required>

    <label class="form-label">marca</label>
<input type="text" class="form-control" name="marca"
       value="<%= editando ? moto.get("marca") : "" %>"
       placeholder="Ejemplo: yamaha"
       maxlength="10" required>

    <label class="form-label">modelo</label>
<input type="text" class="form-control" name="modelo"
       value="<%= editando ? moto.get("modelo") : "" %>"
       placeholder="Ejemplo: 2027"
       maxlength="10" required>

    <label class="form-label">cilindraje</label>
<input type="text" class="form-control" name="cilindraje"
       value="<%= editando ? moto.get("cilindraje") : "" %>"
       placeholder="Ejemplo: 300cc"
       maxlength="10" required>

    <label class="form-label">año</label>
<input type="text" class="form-control" name="año"
       value="<%= editando ? moto.get("año") : "" %>"
       placeholder="Ejemplo: 2023"
       maxlength="10" required>

    <label class="form-label">Propietario</label>

    <select class="form-select" name="id_cliente" required>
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
<script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>

