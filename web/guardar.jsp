<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<jsp:include page="conexion.jsp" />
<%
    request.setCharacterEncoding("UTF-8");

    String cliente  = request.getParameter("Cliente");
    String fechaStr = request.getParameter("Fecha");
    String hora     = request.getParameter("Hora");
    String platillo = request.getParameter("Platillo");
    String estatus  = request.getParameter("Estatus");

    if (cliente==null || fechaStr==null || hora==null || platillo==null || estatus==null ||
        cliente.isEmpty() || fechaStr.isEmpty() || hora.isEmpty() || platillo.isEmpty() || estatus.isEmpty()) {
        out.println("<div class='container mt-5 alert alert-warning'>Faltan datos obligatorios.</div>");
        return;
    }

    Connection con = (Connection) session.getAttribute("conexion");
    if (con == null) { out.println("<div class='container mt-5 alert alert-danger'>Error: conexión no disponible.</div>"); return; }

    PreparedStatement ps = null;
    try {
        String sql = "INSERT INTO pedidos (Cliente, Fecha, Hora, Platillo, Estatus) VALUES (?,?,?,?,?)";
        ps = con.prepareStatement(sql);
        ps.setString(1, cliente);
        ps.setDate(2, java.sql.Date.valueOf(fechaStr)); // YYYY-MM-DD
        ps.setString(3, hora);
        ps.setString(4, platillo);
        ps.setString(5, estatus);
        ps.executeUpdate();
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Pedido guardado</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>body{background:#fff9f5;font-family:Poppins,system-ui}.card{border-radius:1.25rem}</style>
</head>
<body class="d-flex align-items-center justify-content-center min-vh-100">
  <div class="card shadow p-4" style="max-width:520px;width:100%">
    <div class="text-center mb-3"><i class="bi bi-check-circle" style="font-size:3rem"></i></div>
    <h1 class="h4 text-center mb-2">¡Pedido guardado con éxito!</h1>
    <p class="text-center text-muted mb-4">Se registró correctamente.</p>
    <div class="d-flex gap-2 justify-content-center">
      <a href="<%=request.getContextPath()%>/index.jsp" class="btn btn-outline-dark"><i class="bi bi-plus-circle me-1"></i> Registrar otro</a>
      <a href="<%=request.getContextPath()%>/consultar.jsp" class="btn btn-dark"><i class="bi bi-list-ul me-1"></i> Ver pedidos</a>
    </div>
  </div>
</body>
</html>
<%
    } catch (Exception e) {
        out.println("<div class='container mt-5 alert alert-danger'>Error al guardar: " + e.getMessage() + "</div>");
    } finally {
        try { if (ps != null) ps.close(); } catch(Exception ig){}
        try { if (con != null) con.close(); } catch(Exception ig){}
        session.removeAttribute("conexion");
    }
%>
