<%-- 
    Document   : dashbord
    Created on : 21 oct. 2025, 19:14:18
    Author     : zigas
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!DOCTYPE html>
<html>
<head>
    <title>Sistema de Inventarios - Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container">
            <a class="navbar-brand" href="#">Inventario Apellido SA</a>
        </div>
    </nav>
    
    <div class="container mt-4">
        <h2>Panel de Administración</h2>
        <div class="row mt-4">
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Registrar Producto</h5>
                        <a href="registro.jsp" class="btn btn-primary">Acceder</a>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h5 class="card-title">Listar Productos</h5>
                        <a href="ListadoServlet" class="btn btn-success">Ver Lista</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
