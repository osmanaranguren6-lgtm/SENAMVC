package sena.controller;

import sena.dao.AprendizDAO;
import sena.model.Aprendiz;
import java.util.List;
import java.io.Serializable;

/**
 * Controlador JavaBean para gestionar la lógica de negocio de Aprendices
 */
public class AprendizController implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private AprendizDAO aprendizDAO;
    private Aprendiz aprendiz;
    private List<Aprendiz> aprendices;
    private String mensaje;
    private String tipoMensaje;
    
    public AprendizController() {
        this.aprendizDAO = new AprendizDAO();
        this.aprendiz = new Aprendiz();
    }
    
    public String listar() {
        try {
            aprendices = aprendizDAO.listar();
            return "success";
        } catch (Exception e) {
            mensaje = "Error al listar aprendices: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    public String buscar(String criterio) {
        try {
            if (criterio != null && !criterio.trim().isEmpty()) {
                aprendices = aprendizDAO.buscar(criterio);
            } else {
                aprendices = aprendizDAO.listar();
            }
            return "success";
        } catch (Exception e) {
            mensaje = "Error en la búsqueda: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    public String obtenerPorId(int id) {
        try {
            aprendiz = aprendizDAO.obtenerPorId(id);
            if (aprendiz == null) {
                mensaje = "Aprendiz no encontrado";
                tipoMensaje = "warning";
                return "notfound";
            }
            return "success";
        } catch (Exception e) {
            mensaje = "Error al obtener aprendiz: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    public String crear(Aprendiz nuevoAprendiz) {
        try {
            if (aprendizDAO.insertar(nuevoAprendiz)) {
                mensaje = "Aprendiz registrado exitosamente";
                tipoMensaje = "success";
                return "success";
            } else {
                mensaje = "Error al registrar el aprendiz";
                tipoMensaje = "danger";
                return "error";
            }
        } catch (Exception e) {
            mensaje = "Error: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    public String actualizar(Aprendiz aprendizActualizado) {
        try {
            if (aprendizDAO.actualizar(aprendizActualizado)) {
                mensaje = "Aprendiz actualizado exitosamente";
                tipoMensaje = "success";
                return "success";
            } else {
                mensaje = "Error al actualizar el aprendiz";
                tipoMensaje = "danger";
                return "error";
            }
        } catch (Exception e) {
            mensaje = "Error: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    public String eliminar(int id) {
        try {
            if (aprendizDAO.eliminar(id)) {
                mensaje = "Aprendiz eliminado exitosamente";
                tipoMensaje = "success";
                return "success";
            } else {
                mensaje = "Error al eliminar el aprendiz";
                tipoMensaje = "danger";
                return "error";
            }
        } catch (Exception e) {
            mensaje = "Error: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    public List<Aprendiz> listarPorFicha(int fichaId) {
        try {
            return aprendizDAO.listarPorFicha(fichaId);
        } catch (Exception e) {
            mensaje = "Error al listar aprendices de la ficha: " + e.getMessage();
            tipoMensaje = "danger";
            return null;
        }
    }
    
    // Getters y Setters
    public Aprendiz getAprendiz() {
        return aprendiz;
    }
    
    public void setAprendiz(Aprendiz aprendiz) {
        this.aprendiz = aprendiz;
    }
    
    public List<Aprendiz> getAprendices() {
        return aprendices;
    }
    
    public void setAprendices(List<Aprendiz> aprendices) {
        this.aprendices = aprendices;
    }
    
    public String getMensaje() {
        return mensaje;
    }
    
    public void setMensaje(String mensaje) {
        this.mensaje = mensaje;
    }
    
    public String getTipoMensaje() {
        return tipoMensaje;
    }
    
    public void setTipoMensaje(String tipoMensaje) {
        this.tipoMensaje = tipoMensaje;
    }
}
