<%-- 
    Document   : registroProducto
    Created on : 21 oct. 2025, 18:59:05
    Author     : zigas
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Registrar Producto</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h1>Registrar Producto</h1>
        <form action="RegistroProductoServlet" method="post">
            <div class="form-group">
                <label>ID</label>
                <input type="text" class="form-control" name="id" required>
            </div>
            <div class="form-group">
                <label>Nombre</label>
                <input type="text" class="form-control" name="nombre" required>
            </div>
            <div class="form-group">
                <label>Precio</label>
                <input type="number" step="0.01" min="0" class="form-control" name="precio" required>
            </div>
            <div class="form-group">
                <label>Cantidad</label>
                <input type="number" min="0" class="form-control" name="cantidad" required>
            </div>
            <button type="submit" class="btn btn-primary">Guardar</button>
        </form>
    </div>
</body>
</html>
