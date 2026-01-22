package ma.isga.gr1tp1.dao;

import ma.isga.gr1tp1.beans.Livre;
import ma.isga.gr1tp1.beans.Auteur;
import ma.isga.gr1tp1.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LivreDAO {
    private AuteurDAO auteurDAO = new AuteurDAO();
    
    public List<Livre> getAllLivres() {
        List<Livre> livres = new ArrayList<>();
        String sql = "SELECT * FROM LIVRE ORDER BY titre";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Livre livre = extractLivreFromResultSet(rs);
                livres.add(livre);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return livres;
    }
    
    public Livre getLivreById(int isbn) {
        String sql = "SELECT * FROM LIVRE WHERE ISBN = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, isbn);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return extractLivreFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public List<Livre> searchLivres(String searchType, String searchValue) {
        List<Livre> livres = new ArrayList<>();
        String sql = "";
        
        switch (searchType) {
            case "titre":
                sql = "SELECT * FROM LIVRE WHERE titre LIKE ? ORDER BY titre";
                break;
            case "auteur":
                sql = "SELECT L.* FROM LIVRE L JOIN AUTEUR A ON L.matricule = A.matricule " +
                      "WHERE CONCAT(A.prenom, ' ', A.nom) LIKE ? ORDER BY L.titre";
                break;
            case "date":
                sql = "SELECT * FROM LIVRE WHERE date_edition = ? ORDER BY titre";
                break;
            default:
                return getAllLivres();
        }
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            if ("date".equals(searchType)) {
                stmt.setString(1, searchValue);
            } else {
                stmt.setString(1, "%" + searchValue + "%");
            }
            
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Livre livre = extractLivreFromResultSet(rs);
                livres.add(livre);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return livres;
    }
    
    public boolean addLivre(Livre livre) {
        String sql = "INSERT INTO LIVRE (titre, description, date_edition, editeur, matricule) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, livre.getTitre());
            stmt.setString(2, livre.getDescription());
            stmt.setDate(3, new java.sql.Date(livre.getDateEdition().getTime()));
            stmt.setString(4, livre.getEditeur());
            stmt.setInt(5, livre.getMatricule());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                ResultSet generatedKeys = stmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    livre.setIsbn(generatedKeys.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public boolean updateLivre(Livre livre) {
        String sql = "UPDATE LIVRE SET titre = ?, description = ?, date_edition = ?, editeur = ?, matricule = ? WHERE ISBN = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, livre.getTitre());
            stmt.setString(2, livre.getDescription());
            stmt.setDate(3, new java.sql.Date(livre.getDateEdition().getTime()));
            stmt.setString(4, livre.getEditeur());
            stmt.setInt(5, livre.getMatricule());
            stmt.setInt(6, livre.getIsbn());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public boolean deleteLivre(int isbn) {
        String sql = "DELETE FROM LIVRE WHERE ISBN = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, isbn);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    private Livre extractLivreFromResultSet(ResultSet rs) throws SQLException {
        Livre livre = new Livre();
        livre.setIsbn(rs.getInt("ISBN"));
        livre.setTitre(rs.getString("titre"));
        livre.setDescription(rs.getString("description"));
        livre.setDateEdition(rs.getDate("date_edition"));
        livre.setEditeur(rs.getString("editeur"));
        livre.setMatricule(rs.getInt("matricule"));
        
        // Load author information
        Auteur auteur = auteurDAO.getAuteurById(livre.getMatricule());
        livre.setAuteur(auteur);
        
        return livre;
    }
}