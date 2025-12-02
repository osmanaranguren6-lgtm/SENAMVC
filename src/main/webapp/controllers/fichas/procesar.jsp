<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.FichaController, sena.model.Ficha, java.sql.Date" %>
<%
    request.setCharacterEncoding("UTF-8");
    String accion = request.getParameter("accion");
    FichaController controller = new FichaController();
    
    try {
        if ("crear".equals(accion)) {
            Ficha ficha = new Ficha();
            ficha.setNumeroFicha(request.getParameter("numeroFicha"));
            ficha.setProgramaId(Integer.parseInt(request.getParameter("programaId")));
            ficha.setFechaInicio(Date.valueOf(request.getParameter("fechaInicio")));
            ficha.setFechaFin(Date.valueOf(request.getParameter("fechaFin")));
            ficha.setJornada(request.getParameter("jornada"));
            ficha.setEstado(request.getParameter("estado"));
            controller.crear(ficha);
            
        } else if ("editar".equals(accion)) {
            Ficha ficha = new Ficha();
            ficha.setId(Integer.parseInt(request.getParameter("id")));
            ficha.setNumeroFicha(request.getParameter("numeroFicha"));
            ficha.setProgramaId(Integer.parseInt(request.getParameter("programaId")));
            ficha.setFechaInicio(Date.valueOf(request.getParameter("fechaInicio")));
            ficha.setFechaFin(Date.valueOf(request.getParameter("fechaFin")));
            ficha.setJornada(request.getParameter("jornada"));
            ficha.setEstado(request.getParameter("estado"));
            controller.actualizar(ficha);
        }
        
        session.setAttribute("mensaje", controller.getMensaje());
        session.setAttribute("tipoMensaje", controller.getTipoMensaje());
    } catch (Exception e) {
        session.setAttribute("mensaje", "Error: " + e.getMessage());
        session.setAttribute("tipoMensaje", "danger");
    }
    
    response.sendRedirect(request.getContextPath() + "/controllers/fichas/listar.jsp");
%>
