package org.example.models;

import javax.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "doctors")
public class Doctor implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nom;
    private String prenom;
    private String telephone;
    private String specialite;
    private String localTravail;
    private String tempsOuverture;

    public Doctor() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
    public String getPrenom() { return prenom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }
    public String getTelephone() { return telephone; }
    public void setTelephone(String telephone) { this.telephone = telephone; }
    public String getSpecialite() { return specialite; }
    public void setSpecialite(String specialite) { this.specialite = specialite; }

    public String getLocalTravail() { return localTravail; }
    public void setLocalTravail(String localTravail) { this.localTravail = localTravail; }

    public String getTempsOuverture() { return tempsOuverture; }
    public void setTempsOuverture(String tempsOuverture) { this.tempsOuverture = tempsOuverture; }
}
