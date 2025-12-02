package sena.controller;

import sena.dao.FichaDAO;
import sena.model.Ficha;
import java.util.List;
import java.io.Serializable;

/**
 * Controlador JavaBean para gestionar la lógica de negocio de Fichas
 */
public class FichaController implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private FichaDAO fichaDAO;
    private Ficha ficha;
    private List<Ficha> fichas;
    private String mensaje;
    private String tipoMensaje;
    
    public FichaController() {
        this.fichaDAO = new FichaDAO();
        this.ficha = new Ficha();
    }
    
    public String listar() {
        try {
            fichas = fichaDAO.listar();
            return "success";
        } catch (Exception e) {
            mensaje = "Error al listar fichas: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    public String buscar(String criterio) {
        try {
            if (criterio != null && !criterio.trim().isEmpty()) {
                fichas = fichaDAO.buscar(criterio);
            } else {
                fichas = fichaDAO.listar();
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
            ficha = fichaDAO.obtenerPorId(id);
            if (ficha == null) {
                mensaje = "Ficha no encontrada";
                tipoMensaje = "warning";
                return "notfound";
            }
            return "success";
        } catch (Exception e) {
            mensaje = "Error al obtener ficha: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    public String crear(Ficha nuevaFicha) {
        try {
            if (fichaDAO.insertar(nuevaFicha)) {
                mensaje = "Ficha creada exitosamente";
                tipoMensaje = "success";
                return "success";
            } else {
                mensaje = "Error al crear la ficha";
                tipoMensaje = "danger";
                return "error";
            }
        } catch (Exception e) {
            mensaje = "Error: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    public String actualizar(Ficha fichaActualizada) {
        try {
            if (fichaDAO.actualizar(fichaActualizada)) {
                mensaje = "Ficha actualizada exitosamente";
                tipoMensaje = "success";
                return "success";
            } else {
                mensaje = "Error al actualizar la ficha";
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
            if (fichaDAO.eliminar(id)) {
                mensaje = "Ficha eliminada exitosamente";
                tipoMensaje = "success";
                return "success";
            } else {
                mensaje = "Error al eliminar la ficha. Puede tener aprendices asociados.";
                tipoMensaje = "danger";
                return "error";
            }
        } catch (Exception e) {
            mensaje = "Error: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    public int contarAprendices(int fichaId) {
        return fichaDAO.contarAprendices(fichaId);
    }
    
    // Getters y Setters
    public Ficha getFicha() {
        return ficha;
    }
    
    public void setFicha(Ficha ficha) {
        this.ficha = ficha;
    }
    
    public List<Ficha> getFichas() {
        return fichas;
    }
    
    public void setFichas(List<Ficha> fichas) {
        this.fichas = fichas;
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
