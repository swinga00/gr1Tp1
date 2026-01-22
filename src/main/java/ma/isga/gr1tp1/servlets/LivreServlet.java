package ma.isga.gr1tp1.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import ma.isga.gr1tp1.beans.Livre;
import ma.isga.gr1tp1.beans.Auteur;
import ma.isga.gr1tp1.beans.User;
import ma.isga.gr1tp1.dao.LivreDAO;
import ma.isga.gr1tp1.dao.AuteurDAO;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.List;

@WebServlet("/livres")
public class LivreServlet extends HttpServlet {
    private LivreDAO livreDAO;
    private AuteurDAO auteurDAO;

    @Override
    public void init() throws ServletException {
        livreDAO = new LivreDAO();
        auteurDAO = new AuteurDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String searchType = request.getParameter("searchType");
        String searchValue = request.getParameter("searchValue");
        List<Livre> livres;
        
        if (searchType != null && searchValue != null && !searchValue.trim().isEmpty()) {
            livres = livreDAO.searchLivres(searchType, searchValue);
        } else {
            livres = livreDAO.getAllLivres();
        }
        
        List<Auteur> auteurs = auteurDAO.getAllAuteurs();
        request.setAttribute("livres", livres);
        request.setAttribute("auteurs", auteurs);
        request.getRequestDispatcher("/WEB-INF/views/livres.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        // --- CORRECTION MAJEURE ICI ---
        // Si aucune action n'est demandée (cas du forward après Login), on affiche juste la liste.
        if (action == null || action.isEmpty()) {
            doGet(request, response);
            return;
        }

        // Vérification de sécurité UNIQUEMENT pour les actions de modification
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");
        
        if (user == null || !user.isAdmin()) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        try {
            switch (action) {
                case "add": addLivre(request); break;
                case "update": updateLivre(request); break;
                case "delete": deleteLivre(request); break;
            }
            // On réaffiche la liste après l'action
            doGet(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
            doGet(request, response);
        }
    }

    private void addLivre(HttpServletRequest request) throws Exception {
        Livre l = new Livre();
        l.setTitre(request.getParameter("titre"));
        l.setDescription(request.getParameter("description"));
        l.setDateEdition(new SimpleDateFormat("yyyy-MM-dd").parse(request.getParameter("dateEdition")));
        l.setEditeur(request.getParameter("editeur"));
        l.setMatricule(Integer.parseInt(request.getParameter("matricule")));
        livreDAO.addLivre(l);
    }
    
    private void updateLivre(HttpServletRequest request) throws Exception {
        Livre l = new Livre();
        l.setIsbn(Integer.parseInt(request.getParameter("isbn")));
        l.setTitre(request.getParameter("titre"));
        l.setDescription(request.getParameter("description"));
        l.setDateEdition(new SimpleDateFormat("yyyy-MM-dd").parse(request.getParameter("dateEdition")));
        l.setEditeur(request.getParameter("editeur"));
        l.setMatricule(Integer.parseInt(request.getParameter("matricule")));
        livreDAO.updateLivre(l);
    }
    
    private void deleteLivre(HttpServletRequest request) {
        livreDAO.deleteLivre(Integer.parseInt(request.getParameter("isbn")));
    }
}