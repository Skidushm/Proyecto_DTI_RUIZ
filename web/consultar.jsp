<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<jsp:include page="conexion.jsp" />
<%
    Connection con2 = (Connection) session.getAttribute("conexion");
    if (con2 == null) { out.println("<div class='container mt-5 alert alert-danger'>Error: conexión no disponible.</div>"); return; }
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>MiRestaurante — Pedidos</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body{background:#fff9f5;font-family:Poppins,system-ui}
    .table thead th{position:sticky; top:0; background:#fff; z-index:1}
    .status-badge{font-weight:600}
    .status-Pendiente{background:#fff3cd}
    .status-Entregado{background:#d1e7dd}
    .status-Cancelado{background:#f8d7da}
    .toolbar{border-radius:1rem}
  </style>
</head>
<body>
  <header class="bg-white border-bottom">
    <div class="container py-3 d-flex align-items-center justify-content-between">
      <div class="d-flex align-items-center gap-2">
        <img src="<%=request.getContextPath()%>/assets/img/logo.png" width="32" height="32" class="rounded-2" alt="Logo"/>
        <h1 class="h5 mb-0">Pedidos — MiRestaurante</h1>
      </div>
      <div class="d-flex gap-2">
        <a href="<%=request.getContextPath()%>/index.jsp" class="btn btn-dark"><i class="bi bi-plus-circle me-1"></i> Nuevo pedido</a>
        <a href="<%=request.getContextPath()%>/editar.jsp" class="btn btn-warning"><i class="bi bi-pencil-square me-1"></i> Editar por ID</a>
        <a href="<%=request.getContextPath()%>/borrar.jsp" class="btn btn-danger"><i class="bi bi-trash3 me-1"></i> Borrar por ID</a>
      </div>
    </div>
  </header>

  <main class="container py-4">
    <div class="toolbar bg-white p-3 shadow-sm mb-3">
      <form class="row g-2" method="get" action="<%=request.getContextPath()%>/consultar.jsp">
        <div class="col-md-4">
          <label class="form-label small mb-1">Buscar por cliente</label>
          <input type="text" name="q" value="<%= request.getParameter("q") != null ? request.getParameter("q") : "" %>" class="form-control" placeholder="Ej. Ana, Luis...">
        </div>
        <div class="col-md-3">
          <label class="form-label small mb-1">Estatus</label>
          <select class="form-select" name="s">
            <option value="">Todos</option>
            <option value="Pendiente" <%= "Pendiente".equals(request.getParameter("s"))?"selected":"" %>>Pendiente</option>
            <option value="Entregado" <%= "Entregado".equals(request.getParameter("s"))?"selected":"" %>>Entregado</option>
            <option value="Cancelado" <%= "Cancelado".equals(request.getParameter("s"))?"selected":"" %>>Cancelado</option>
          </select>
        </div>
        <div class="col-md-3">
          <label class="form-label small mb-1">Ordenar por</label>
          <select class="form-select" name="o">
            <option value="fh" <%= "fh".equals(request.getParameter("o"))?"selected":"" %>>Fecha DESC, Hora ASC</option>
            <option value="id" <%= "id".equals(request.getParameter("o"))?"selected":"" %>>ID DESC</option>
            <option value="cl" <%= "cl".equals(request.getParameter("o"))?"selected":"" %>>Cliente ASC</option>
          </select>
        </div>
        <div class="col-md-2 d-flex align-items-end">
          <button class="btn btn-dark w-100" type="submit"><i class="bi bi-funnel me-1"></i> Aplicar</button>
        </div>
      </form>
    </div>

    <div class="table-responsive shadow-sm">
      <table class="table align-middle table-hover bg-white">
        <thead>
          <tr>
            <th>ID</th><th>Cliente</th><th>Fecha</th><th>Hora</th><th>Platillo</th><th>Estatus</th><th>Acciones</th>
          </tr>
        </thead>
        <tbody>
        <%
          String q = request.getParameter("q");
          String s = request.getParameter("s");
          String o = request.getParameter("o");

          StringBuilder sql = new StringBuilder("SELECT ID, Cliente, Fecha, Hora, Platillo, Estatus FROM pedidos");
          boolean whereAdded = false;
          if (q != null && !q.trim().isEmpty()) { sql.append(" WHERE Cliente LIKE ?"); whereAdded = true; }
          if (s != null && !s.trim().isEmpty()) { sql.append(whereAdded ? " AND" : " WHERE").append(" Estatus = ?"); whereAdded = true; }

          if ("id".equals(o))       sql.append(" ORDER BY ID DESC");
          else if ("cl".equals(o))  sql.append(" ORDER BY Cliente ASC");
          else                      sql.append(" ORDER BY Fecha DESC, Hora ASC");

          PreparedStatement pst = null; ResultSet rs = null; boolean hay = false;
          try {
            pst = con2.prepareStatement(sql.toString());
            int idx = 1;
            if (q != null && !q.trim().isEmpty()) pst.setString(idx++, "%" + q.trim() + "%");
            if (s != null && !s.trim().isEmpty()) pst.setString(idx++, s.trim());
            rs = pst.executeQuery();
            while (rs.next()) { hay = true;
        %>
            <tr>
              <td><%= rs.getInt("ID") %></td>
              <td><%= rs.getString("Cliente") %></td>
              <td><%= rs.getDate("Fecha") %></td>
              <td><%= rs.getString("Hora") %></td>
              <td><%= rs.getString("Platillo") %></td>
              <td><span class="badge status-badge <%= "status-" + rs.getString("Estatus") %>"><%= rs.getString("Estatus") %></span></td>
              <td class="d-flex gap-1">
                <a href="<%=request.getContextPath()%>/editar.jsp?ID=<%= rs.getInt("ID") %>" class="btn btn-sm btn-warning">
                  <i class="bi bi-pencil-square"></i>
                </a>
                <a href="<%=request.getContextPath()%>/borrar.jsp?ID=<%= rs.getInt("ID") %>" class="btn btn-sm btn-outline-danger">
                  <i class="bi bi-trash3"></i>
                </a>
              </td>
            </tr>
        <%
            }
            if (!hay) {
        %>
            <tr><td colspan="7" class="text-center text-muted py-4"><i class="bi bi-emoji-neutral me-1"></i> Sin registros que coincidan</td></tr>
        <%
            }
          } catch(Exception e){
            out.println("<tr><td colspan='7' class='text-danger'>Error: "+ e.getMessage() +"</td></tr>");
          } finally {
            try { if (rs != null) rs.close(); } catch(Exception ig){}
            try { if (pst != null) pst.close(); } catch(Exception ig){}
            try { con2.close(); } catch(Exception ig){}
            session.removeAttribute("conexion");
          }
        %>
        </tbody>
      </table>
    </div>

    <div class="mt-3 text-end">
      <a href="<%=request.getContextPath()%>/index.jsp" class="btn btn-outline-dark">
        <i class="bi bi-arrow-left me-1"></i> Volver
      </a>
    </div>
  </main>
</body>
</html>
