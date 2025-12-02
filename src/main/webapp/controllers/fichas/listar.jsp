<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.FichaController" %>
<%
    // CONTROLADOR: Procesa la lógica de negocio
    request.setCharacterEncoding("UTF-8");
    
    FichaController controller = new FichaController();
    String buscar = request.getParameter("buscar");
    
    String resultado;
    if (buscar != null && !buscar.trim().isEmpty()) {
        resultado = controller.buscar(buscar);
        request.setAttribute("buscar", buscar);
    } else {
        resultado = controller.listar();
    }
    
    request.setAttribute("fichas", controller.getFichas());
    request.setAttribute("fichaController", controller);
    request.setAttribute("titulo", "Fichas - Sistema SENA MVC");
    
    RequestDispatcher dispatcher = request.getRequestDispatcher("/views/fichas/listar.jsp");
    dispatcher.forward(request, response);
%>
