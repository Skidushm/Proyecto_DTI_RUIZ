<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<jsp:include page="conexion.jsp" />
<%
    request.setCharacterEncoding("UTF-8");
    String idStr = request.getParameter("ID");
    Connection con = (Connection) session.getAttribute("conexion");
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Borrar pedido</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body{background:#fff9f5;font-family:Poppins,system-ui}
    .card{border-radius:1.25rem}
  </style>
</head>
<body class="d-flex align-items-center justify-content-center min-vh-100">

<div class="card shadow p-4" style="max-width:540px;width:100%">
  <h1 class="h4 mb-3"><i class="bi bi-trash3 me-2"></i>Borrar pedido</h1>

  <form method="get" action="<%=request.getContextPath()%>/borrar.jsp" class="row g-3">
    <div class="col-12">
      <label class="form-label">ID del pedido</label>
      <div class="input-group">
        <span class="input-group-text"><i class="bi bi-hash"></i></span>
        <input type="number" name="ID" class="form-control" placeholder="Ej. 1001" value="<%= idStr != null ? idStr : "" %>" required>
      </div>
    </div>
    <div class="col-12 d-flex gap-2">
      <button type="submit" class="btn btn-danger"><i class="bi bi-trash3 me-1"></i> Borrar</button>
      <a href="<%=request.getContextPath()%>/consultar.jsp" class="btn btn-outline-dark"><i class="bi bi-list-ul me-1"></i> Ver pedidos</a>
    </div>
  </form>

  <div class="pt-3">
<%
    if (idStr != null && !idStr.isEmpty()) {
        if (con == null) {
            out.println("<div class='alert alert-danger mt-3'>Error: conexión no disponible.</div>");
        } else {
            PreparedStatement ps = null;
            try {
                String sql = "DELETE FROM pedidos WHERE ID = ?";
                ps = con.prepareStatement(sql);
                ps.setInt(1, Integer.parseInt(idStr));
                int filas = ps.executeUpdate();

                if (filas > 0) {
                    out.println("<div class='alert alert-success mt-3'>Pedido con ID " + idStr + " eliminado correctamente.</div>");
                } else {
                    out.println("<div class='alert alert-warning mt-3'>No se encontró el pedido con ID " + idStr + ".</div>");
                }
            } catch(Exception e){
                out.println("<div class='alert alert-danger mt-3'>Error al borrar: "+ e.getMessage() +"</div>");
            } finally {
                try { if (ps != null) ps.close(); } catch(Exception ig){}
                try { if (con != null) con.close(); } catch(Exception ig){}
                session.removeAttribute("conexion");
            }
        }
    } else {
        out.println("<div class='text-muted small'>Ingresa un ID y presiona <strong>Borrar</strong>.</div>");
    }
%>
  </div>
</div>

</body>
</html>
