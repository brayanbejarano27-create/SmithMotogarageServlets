<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="theme-color" content="#111111">
    <title>Smith Motogarage</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/estilos.css?v=20261129">
</head>
<body class="pagina-inicio">
    <nav class="navbar navbar-dark barra-superior">
        <div class="container">
            <a class="navbar-brand marca" href="<%= request.getContextPath() %>/">
                SMITH <span class="texto-naranja">MOTOGARAGE</span>
            </a>
            <span class="marca-detalle">SERVICIO · CUIDADO · CONFIANZA</span>
        </div>
    </nav>

    <main class="container contenido-inicio">
        <div class="row align-items-center">
            <section class="col-lg-7 texto-hero">
                <span class="etiqueta"><span class="punto-naranja"></span> GESTIÓN Y CONTROL</span>
                <h1 class="titulo-inicio">Tu motocicleta,<br><span>siempre al día.</span></h1>
                <p class="descripcion-inicio">
                    Bienvenido a Smith Motogarage. Administra tus motocicletas y lleva el control
                    de su información desde una sola plataforma.
                </p>
                <a href="<%= request.getContextPath() %>/motocicletas"
                   class="btn btn-warning boton-inicio">
                    INGRESAR AL MÓDULO <span aria-hidden="true">→</span>
                </a>
                <p class="nota-inicio">Toda la información de tu taller, en un solo lugar.</p>
            </section>

            <section class="col-lg-5 panel-hero" aria-label="Smith Motogarage">
                <div class="aro aro-externo"></div>
                <div class="aro aro-interno"></div>
                <div class="icono-moto" aria-hidden="true"><span>🏍️</span></div>
                <div class="placa-hero"><span class="punto-estado"></span> LISTO PARA RODAR</div>
                <h2 class="texto-blanco">SMITH <span class="texto-naranja">MOTOGARAGE</span></h2>
                <p class="texto-secundario">Tecnología para el cuidado de tu motocicleta</p>
            </section>
        </div>
    </main>

    <footer class="pie-inicio">
        <span>SMITH MOTOGARAGE</span><span>© 2026 · Gestión de mantenimiento</span>
    </footer>
</body>
</html>

