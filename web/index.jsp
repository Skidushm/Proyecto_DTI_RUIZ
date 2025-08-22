<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>MiRestaurante — Registrar Pedido</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/estilos.css">
  <style>
    body{background:#fff9f5;font-family:Poppins,system-ui}
    .btn-gradient{background:linear-gradient(90deg,#111,#333);border:0}
    .brand-gradient{background:linear-gradient(90deg,#111,#555);-webkit-background-clip:text;color:transparent}
    .glass{background:rgba(255,255,255,.75);backdrop-filter:blur(6px);border:1px solid rgba(0,0,0,.05)}
    .card-lift{border-radius:1.25rem}
  </style>
</head>
<body>
  <!-- NAVBAR -->
  <nav class="navbar navbar-expand-lg bg-white border-bottom sticky-top">
    <div class="container">
      <a class="navbar-brand d-flex align-items-center gap-2" href="<%=request.getContextPath()%>/index.jsp">
        <img src="<%=request.getContextPath()%>/assets/img/restaurant.jpg" alt="Logo" width="32" height="32" class="rounded-2">
        <span>Mi<span class="brand-gradient">Restaurante</span></span>
      </a>
      <div class="d-flex gap-2">
        <a href="<%=request.getContextPath()%>/consultar.jsp" class="btn btn-outline-dark">
          <i class="bi bi-list-ul me-1"></i> Ver pedidos
        </a>
        <a href="<%=request.getContextPath()%>/editar.jsp" class="btn btn-warning">
          <i class="bi bi-pencil-square me-1"></i> Editar por ID
        </a>
      </div>
    </div>
  </nav>

  <!-- HERO -->
  <section class="container mt-4 hero d-flex align-items-center p-4 p-sm-5">
    <div class="col-12 col-lg-7">
      <h1 class="display-5 fw-bold mb-2">Registra pedidos con estilo</h1>
      <p class="lead mb-3">Un flujo rápido y claro para tomar órdenes, minimizar errores y acelerar el servicio.</p>
      <div class="d-flex gap-2">
        <a href="#pedido" class="btn btn-gradient text-white"><i class="bi bi-plus-circle me-1"></i> Nuevo pedido</a>
        <a href="<%=request.getContextPath()%>/consultar.jsp" class="btn btn-outline-dark"><i class="bi bi-speedometer2 me-1"></i> Ir al panel</a>
      </div>
    </div>
  </section>

  <!-- FORMULARIO -->
  <main id="pedido" class="container py-4">
    <div class="row g-4">
      <div class="col-12 col-lg-8">
        <div class="card glass card-lift">
          <div class="card-body p-4 p-sm-5">
            <h2 class="h4 fw-bold mb-3"><i class="bi bi-receipt-cutoff me-2"></i> Registrar pedido</h2>

            <form action="<%=request.getContextPath()%>/guardar.jsp" method="post" class="row g-3">
              <!-- ID eliminado: la BD lo autogenera -->

              <div class="col-md-8">
                <label class="form-label">Cliente</label>
                <div class="input-group">
                  <span class="input-group-text"><i class="bi bi-person"></i></span>
                  <input type="text" name="Cliente" class="form-control" placeholder="Nombre del cliente" required>
                </div>
              </div>

              <div class="col-md-6">
                <label class="form-label">Fecha</label>
                <div class="input-group">
                  <span class="input-group-text"><i class="bi bi-calendar3"></i></span>
                  <input type="date" name="Fecha" class="form-control" required>
                </div>
              </div>

              <div class="col-md-6">
                <label class="form-label">Hora</label>
                <div class="input-group">
                  <span class="input-group-text"><i class="bi bi-clock"></i></span>
                  <input type="time" name="Hora" class="form-control" required>
                </div>
              </div>

              <div class="col-md-8">
                <label class="form-label">Platillo</label>
                <div class="input-group">
                  <span class="input-group-text"><i class="bi bi-egg-fried"></i></span>
                  <input type="text" name="Platillo" class="form-control" placeholder="Ej. Enchiladas suizas" required>
                </div>
              </div>

              <div class="col-md-4">
                <label class="form-label">Estatus del pedido</label>
                <select name="Estatus" class="form-select" required>
                  <option value="Pendiente">Pendiente</option>
                  <option value="Entregado">Entregado</option>
                  <option value="Cancelado">Cancelado</option>
                </select>
              </div>

              <div class="col-12 d-flex gap-2 pt-2">
                <!-- Botón Guardar -->
                <button type="submit" class="btn btn-gradient text-white">
                  <i class="bi bi-check2-circle me-1"></i> Guardar pedido
                </button>
                <!-- Botón Ver pedidos -->
                <a href="<%=request.getContextPath()%>/consultar.jsp" class="btn btn-outline-dark">
                  <i class="bi bi-list-ul me-1"></i> Ver pedidos
                </a>
                <!-- Botón Borrar (va a borrar.jsp) -->
                <a href="<%=request.getContextPath()%>/borrar.jsp" class="btn btn-danger">
                  <i class="bi bi-trash3 me-1"></i> Borrar pedido
                </a>
                <!-- Botón
