<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.AprendizController" %>
<%
    request.setCharacterEncoding("UTF-8");
    AprendizController controller = new AprendizController();
    String buscar = request.getParameter("buscar");
    
    String resultado;
    if (buscar != null && !buscar.trim().isEmpty()) {
        resultado = controller.buscar(buscar);
        request.setAttribute("buscar", buscar);
    } else {
        resultado = controller.listar();
    }
    
    request.setAttribute("aprendices", controller.getAprendices());
    request.setAttribute("titulo", "Aprendices - Sistema SENA MVC");
    
    RequestDispatcher dispatcher = request.getRequestDispatcher("/views/aprendices/listar.jsp");
    dispatcher.forward(request, response);
%>
