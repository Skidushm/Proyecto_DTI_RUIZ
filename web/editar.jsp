<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<jsp:include page="conexion.jsp" />
<%
    request.setCharacterEncoding("UTF-8");
    String method = request.getMethod();
    String idStr  = request.getParameter("ID");
    Connection con = (Connection) session.getAttribute("conexion");

    // Variables para bind en el form
    Integer ID = null;
    String Cliente = "";
    String Fecha = "";
    String Hora = "";
    String Platillo = "";
    String Estatus = "";

    String mensaje = null;
    String tipoMsg = "info";

    if ("POST".equalsIgnoreCase(method)) {
        // Actualizar
        try {
            ID       = Integer.parseInt(request.getParameter("ID"));
            Cliente  = request.getParameter("Cliente");
            Fecha    = request.getParameter("Fecha");
            Hora     = request.getParameter("Hora");
            Platillo = request.getParameter("Platillo");
            Estatus  = request.getParameter("Estatus");

            if (con == null) throw new Exception("Conexión no disponible.");

            String sqlUp = "UPDATE pedidos SET Cliente=?, Fecha=?, Hora=?, Platillo=?, Estatus=? WHERE ID=?";
            PreparedStatement psUp = con.prepareStatement(sqlUp);
            psUp.setString(1, Cliente);
            psUp.setDate(2, java.sql.Date.valueOf(Fecha)); // YYYY-MM-DD
            psUp.setString(3, Hora);
            psUp.setString(4, Platillo);
            psUp.setString(5, Estatus);
            psUp.setInt(6, ID);

            int rows = psUp.executeUpdate();
            psUp.close();

            if (rows > 0) {
                mensaje = "Pedido actualizado correctamente.";
                tipoMsg = "success";
            } else {
                mensaje = "No se encontró el ID especificado.";
                tipoMsg = "warning";
            }
        } catch(Exception e){
            mensaje = "Error al actualizar: " + e.getMessage();
            tipoMsg = "danger";
        } finally {
            try { if (con != null) con.close(); } catch(Exception ig){}
            session.removeAttribute("conexion");
        }
    } else if (idStr != null && !idStr.isEmpty()) {
        // Cargar datos por ID
        try {
            if (con == null) throw new Exception("Conexión no disponible.");
            String sqlSel = "SELECT ID, Cliente, Fecha, Hora, Platillo, Estatus FROM pedidos WHERE ID = ?";
            PreparedStatement psSel = con.prepareStatement(sqlSel);
            psSel.setInt(1, Integer.parseInt(idStr));
            ResultSet rs = psSel.executeQuery();
            if (rs.next()) {
                ID       = rs.getInt("ID");
                Cliente  = rs.getString("Cliente");
                Fecha    = rs.getDate("Fecha").toString(); // YYYY-MM-DD
                Hora     = rs.getString("Hora");
                Platillo = rs.getString("Platillo");
                Estatus  = rs.getString("Estatus");
            } else {
                mensaje = "No se encontró el pedido con ID " + idStr + ".";
                tipoMsg = "warning";
            }
            rs.close();
            psSel.close();
        } catch(Exception e){
            mensaje = "Error al cargar: " + e.getMessage();
            tipoMsg = "danger";
        } finally {
            try { if (con != null) con.close(); } catch(Exception ig){}
            session.removeAttribute("conexion");
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Editar pedido</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body{background:#fff9f5;font-family:Poppins,system-ui}
    .card{border-radius:1.25rem}
  </style>
</head>
<body class="d-flex align-items-center justify-content-center min-vh-100">
  <div class="card shadow p-4" style="max-width:700px;width:100%">
    <h1 class="h4 mb-3"><i class="bi bi-pencil-square me-2"></i>Editar pedido</h1>

    <!-- Mensajes -->
    <% if (mensaje != null) { %>
      <div class="alert alert-<%= tipoMsg %>"><%= mensaje %></div>
      <div class="d-flex gap-2 mb-3">
        <a href="<%=request.getContextPath()%>/consultar.jsp" class="btn btn-dark"><i class="bi bi-list-ul me-1"></i> Ver pedidos</a>
        <a href="<%=request.getContextPath()%>/editar.jsp" class="btn btn-outline-secondary"><i class="bi bi-search me-1"></i> Editar otro</a>
        <a href="<%=request.getContextPath()%>/index.jsp" class="btn btn-outline-dark"><i class="bi bi-plus-circle me-1"></i> Registrar nuevo</a>
      </div>
    <% } %>

    <!-- Paso 1: Buscar por ID (cuando no hay datos cargados y no es POST exitoso) -->
    <% if (("GET".equalsIgnoreCase(method) && (ID == null)) && (mensaje == null || !"success".equals(tipoMsg))) { %>
      <form method="get" action="<%=request.getContextPath()%>/editar.jsp" class="row g-3 mb-3">
        <div class="col-12">
          <label class="form-label">ID del pedido</label>
          <div class="input-group">
            <span class="input-group-text"><i class="bi bi-hash"></i></span>
            <input type="number" name="ID" class="form-control" placeholder="Ej. 1001" value="<%= idStr != null ? idStr : "" %>" required>
          </div>
        </div>
        <div class="col-12 d-flex gap-2">
          <button type="submit" class="btn btn-warning"><i class="bi bi-search me-1"></i> Cargar pedido</button>
          <a href="<%=request.getContextPath()%>/consultar.jsp" class="btn btn-outline-dark"><i class="bi bi-list-ul me-1"></i> Ver pedidos</a>
        </div>
      </form>
    <% } %>

    <!-- Paso 2: Formulario de edición (cuando hay datos cargados) -->
    <% if (ID != null && "GET".equalsIgnoreCase(method)) { %>
      <form method="post" action="<%=request.getContextPath()%>/editar.jsp" class="row g-3">
        <input type="hidden" name="ID" value="<%= ID %>">

        <div class="col-md-8">
          <label class="form-label">Cliente</label>
          <div class="input-group">
            <span class="input-group-text"><i class="bi bi-person"></i></span>
            <input type="text" name="Cliente" class="form-control" value="<%= Cliente %>" required>
          </div>
        </div>

        <div class="col-md-6">
          <label class="form-label">Fecha</label>
          <div class="input-group">
            <span class="input-group-text"><i class="bi bi-calendar3"></i></span>
            <input type="date" name="Fecha" class="form-control" value="<%= Fecha %>" required>
          </div>
        </div>

        <div class="col-md-6">
          <label class="form-label">Hora</label>
          <div class="input-group">
            <span class="input-group-text"><i class="bi bi-clock"></i></span>
            <input type="time" name="Hora" class="form-control" value="<%= Hora %>" required>
          </div>
        </div>

        <div class="col-md-8">
          <label class="form-label">Platillo</label>
          <div class="input-group">
            <span class="input-group-text"><i class="bi bi-egg-fried"></i></span>
            <input type="text" name="Platillo" class="form-control" value="<%= Platillo %>" required>
          </div>
        </div>

        <div class="col-md-4">
          <label class="form-label">Estatus</label>
          <select name="Estatus" class="form-select" required>
            <option value="Pendiente" <%= "Pendiente".equals(Estatus)?"selected":"" %>>Pendiente</option>
            <option value="Entregado" <%= "Entregado".equals(Estatus)?"selected":"" %>>Entregado</option>
            <option value="Cancelado" <%= "Cancelado".equals(Estatus)?"selected":"" %>>Cancelado</option>
          </select>
        </div>

        <div class="col-12 d-flex gap-2 pt-2">
          <button type="submit" class="btn btn-warning"><i class="bi bi-check2-square me-1"></i> Guardar cambios</button>
          <a href="<%=request.getContextPath()%>/consultar.jsp" class="btn btn-outline-dark"><i class="bi bi-list-ul me-1"></i> Ver pedidos</a>
          <a href="<%=request.getContextPath()%>/editar.jsp" class="btn btn-outline-secondary"><i class="bi bi-search me-1"></i> Editar otro</a>
        </div>
      </form>
    <% } %>

  </div>
</body>
</html>
