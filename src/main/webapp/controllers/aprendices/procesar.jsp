<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.AprendizController, sena.model.Aprendiz" %>
<%
    request.setCharacterEncoding("UTF-8");
    String accion = request.getParameter("accion");
    AprendizController controller = new AprendizController();
    
    try {
        if ("crear".equals(accion)) {
            Aprendiz aprendiz = new Aprendiz();
            aprendiz.setTipoDocumento(request.getParameter("tipoDocumento"));
            aprendiz.setNumeroDocumento(request.getParameter("numeroDocumento"));
            aprendiz.setNombres(request.getParameter("nombres"));
            aprendiz.setApellidos(request.getParameter("apellidos"));
            aprendiz.setEmail(request.getParameter("email"));
            aprendiz.setTelefono(request.getParameter("telefono"));
            aprendiz.setDireccion(request.getParameter("direccion"));
            aprendiz.setFichaId(Integer.parseInt(request.getParameter("fichaId")));
            aprendiz.setEstado(request.getParameter("estado"));
            controller.crear(aprendiz);
            
        } else if ("editar".equals(accion)) {
            Aprendiz aprendiz = new Aprendiz();
            aprendiz.setId(Integer.parseInt(request.getParameter("id")));
            aprendiz.setTipoDocumento(request.getParameter("tipoDocumento"));
            aprendiz.setNumeroDocumento(request.getParameter("numeroDocumento"));
            aprendiz.setNombres(request.getParameter("nombres"));
            aprendiz.setApellidos(request.getParameter("apellidos"));
            aprendiz.setEmail(request.getParameter("email"));
            aprendiz.setTelefono(request.getParameter("telefono"));
            aprendiz.setDireccion(request.getParameter("direccion"));
            aprendiz.setFichaId(Integer.parseInt(request.getParameter("fichaId")));
            aprendiz.setEstado(request.getParameter("estado"));
            controller.actualizar(aprendiz);
        }
        
        session.setAttribute("mensaje", controller.getMensaje());
        session.setAttribute("tipoMensaje", controller.getTipoMensaje());
    } catch (Exception e) {
        session.setAttribute("mensaje", "Error: " + e.getMessage());
        session.setAttribute("tipoMensaje", "danger");
    }
    
    response.sendRedirect(request.getContextPath() + "/controllers/aprendices/listar.jsp");
%>
