package ma.isga.gr1tp1.dao;

import ma.isga.gr1tp1.beans.Auteur;
import ma.isga.gr1tp1.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AuteurDAO {
    
    public List<Auteur> getAllAuteurs() {
        List<Auteur> auteurs = new ArrayList<>();
        String sql = "SELECT * FROM AUTEUR ORDER BY nom, prenom";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Auteur auteur = extractAuteurFromResultSet(rs);
                auteurs.add(auteur);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return auteurs;
    }
    
    public Auteur getAuteurById(int matricule) {
        String sql = "SELECT * FROM AUTEUR WHERE matricule = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, matricule);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return extractAuteurFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public boolean addAuteur(Auteur auteur) {
        String sql = "INSERT INTO AUTEUR (nom, prenom, genre) VALUES (?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, auteur.getNom());
            stmt.setString(2, auteur.getPrenom());
            stmt.setString(3, auteur.getGenre());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                ResultSet generatedKeys = stmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    auteur.setMatricule(generatedKeys.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public boolean updateAuteur(Auteur auteur) {
        String sql = "UPDATE AUTEUR SET nom = ?, prenom = ?, genre = ? WHERE matricule = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, auteur.getNom());
            stmt.setString(2, auteur.getPrenom());
            stmt.setString(3, auteur.getGenre());
            stmt.setInt(4, auteur.getMatricule());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public boolean deleteAuteur(int matricule) {
        String sql = "DELETE FROM AUTEUR WHERE matricule = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, matricule);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    private Auteur extractAuteurFromResultSet(ResultSet rs) throws SQLException {
        Auteur auteur = new Auteur();
        auteur.setMatricule(rs.getInt("matricule"));
        auteur.setNom(rs.getString("nom"));
        auteur.setPrenom(rs.getString("prenom"));
        auteur.setGenre(rs.getString("genre"));
        return auteur;
    }
}