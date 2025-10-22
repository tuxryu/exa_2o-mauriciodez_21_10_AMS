<%-- 
    Document   : editarProducto
    Created on : 21 oct. 2025, 19:00:14
    Author     : zigas
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modelo.Producto" %>

<%
    Producto producto = (Producto) request.getAttribute("producto");
%>
<html>
<head>
    <title>Editar Producto</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h1>Editar Producto</h1>
        <form action="EditarProductoServlet" method="post">
            <input type="hidden" name="id" value="<%= producto.getId() %>">
            <div class="form-group">
                <label>Nombre</label>
                <input type="text" class="form-control" name="nombre" value="<%= producto.getNombre() %>" required>
            </div>
            <div class="form-group">
                <label>Precio</label>
                <input type="number" step="0.01" min="0" class="form-control" name="precio" value="<%= producto.getPrecio() %>" required>
            </div>
            <div class="form-group">
                <label>Cantidad</label>
                <input type="number" min="0" class="form-control" name="cantidad" value="<%= producto.getCantidad() %>" required>
            </div>
            <button type="submit" class="btn btn-primary">Actualizar</button>
        </form>
    </div>
</body>
</html>
