package org.example.models;

import javax.persistence.*;
import java.io.Serializable;
import java.util.Date;

@Entity
@Table(name = "rendez_vous")
public class RendezVous implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Temporal(TemporalType.TIMESTAMP)
    private Date dateHeure;

    private String description;

    @ManyToOne
    @JoinColumn(name = "patient_id")
    private Patient patient;

    public RendezVous() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Date getDateHeure() { return dateHeure; }
    public void setDateHeure(Date dateHeure) { this.dateHeure = dateHeure; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public Patient getPatient() { return patient; }
    public void setPatient(Patient patient) { this.patient = patient; }
}
