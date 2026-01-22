package ma.isga.gr1tp1.beans;

import java.io.Serializable;
import java.util.Date;

public class Livre implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private int isbn;
    private String titre;
    private String description;
    private Date dateEdition;
    private String editeur;
    private int matricule;
    private Auteur auteur;
    
    public Livre() {
    }
    
    public Livre(int isbn, String titre, String description, Date dateEdition, 
                 String editeur, int matricule) {
        this.isbn = isbn;
        this.titre = titre;
        this.description = description;
        this.dateEdition = dateEdition;
        this.editeur = editeur;
        this.matricule = matricule;
    }
    
    // Getters and Setters
    public int getIsbn() {
        return isbn;
    }
    
    public void setIsbn(int isbn) {
        this.isbn = isbn;
    }
    
    public String getTitre() {
        return titre;
    }
    
    public void setTitre(String titre) {
        this.titre = titre;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public Date getDateEdition() {
        return dateEdition;
    }
    
    public void setDateEdition(Date dateEdition) {
        this.dateEdition = dateEdition;
    }
    
    public String getEditeur() {
        return editeur;
    }
    
    public void setEditeur(String editeur) {
        this.editeur = editeur;
    }
    
    public int getMatricule() {
        return matricule;
    }
    
    public void setMatricule(int matricule) {
        this.matricule = matricule;
    }
    
    public Auteur getAuteur() {
        return auteur;
    }
    
    public void setAuteur(Auteur auteur) {
        this.auteur = auteur;
    }
    
    @Override
    public String toString() {
        return "Livre{" +
                "isbn=" + isbn +
                ", titre='" + titre + '\'' +
                ", description='" + description + '\'' +
                ", dateEdition=" + dateEdition +
                ", editeur='" + editeur + '\'' +
                ", matricule=" + matricule +
                '}';
    }
}