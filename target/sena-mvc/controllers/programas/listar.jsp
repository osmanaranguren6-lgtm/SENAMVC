<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.ProgramaController" %>
<%
    // CONTROLADOR: Procesa la lógica de negocio
    request.setCharacterEncoding("UTF-8");
    
    // Instanciar el controlador
    ProgramaController controller = new ProgramaController();
    
    // Obtener parámetro de búsqueda
    String buscar = request.getParameter("buscar");
    
    // Ejecutar acción del controlador
    String resultado;
    if (buscar != null && !buscar.trim().isEmpty()) {
        resultado = controller.buscar(buscar);
        request.setAttribute("buscar", buscar);
    } else {
        resultado = controller.listar();
    }
    
    // Pasar datos a la vista
    request.setAttribute("programas", controller.getProgramas());
    request.setAttribute("titulo", "Programas - Sistema SENA MVC");
    
    // Redirigir a la vista
    RequestDispatcher dispatcher = request.getRequestDispatcher("/views/programas/listar.jsp");
    dispatcher.forward(request, response);
%>
