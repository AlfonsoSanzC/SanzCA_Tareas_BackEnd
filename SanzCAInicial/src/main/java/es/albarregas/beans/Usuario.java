package es.albarregas.beans;

import java.util.Date;
import java.io.Serializable;

public class Usuario implements Serializable {

    private String nombre;
    private Date fechaNac;
    private Double salario;

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public Date getfechaNac() {
        return fechaNac;
    }

    public void setfechaNac(Date fechaNac) {
        this.fechaNac = fechaNac;
    }

    public Double getSalario() {
        return salario;
    }

    public void setSalario(Double salario) {
        this.salario = salario;
    }

}
