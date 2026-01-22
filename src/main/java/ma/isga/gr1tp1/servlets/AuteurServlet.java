package ma.isga.gr1tp1.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import ma.isga.gr1tp1.beans.Auteur;
import ma.isga.gr1tp1.beans.User;
import ma.isga.gr1tp1.dao.AuteurDAO;

import java.io.IOException;
import java.util.List;

@WebServlet("/auteurs")
public class AuteurServlet extends HttpServlet {
    private AuteurDAO auteurDAO;
    
    @Override
    public void init() throws ServletException {
        auteurDAO = new AuteurDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Auteur> auteurs = auteurDAO.getAllAuteurs();
        request.setAttribute("auteurs", auteurs);
        request.getRequestDispatcher("/WEB-INF/views/auteurs.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");
        
        if (user == null || !user.isAdmin()) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            switch (action) {
                case "add":
                    addAuteur(request);
                    break;
                case "update":
                    updateAuteur(request);
                    break;
                case "delete":
                    deleteAuteur(request);
                    break;
            }
            response.sendRedirect(request.getContextPath() + "/auteurs");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
            doGet(request, response);
        }
    }
    
    private void addAuteur(HttpServletRequest request) {
        Auteur auteur = new Auteur();
        auteur.setNom(request.getParameter("nom"));
        auteur.setPrenom(request.getParameter("prenom"));
        auteur.setGenre(request.getParameter("genre"));
        
        auteurDAO.addAuteur(auteur);
    }
    
    private void updateAuteur(HttpServletRequest request) {
        Auteur auteur = new Auteur();
        auteur.setMatricule(Integer.parseInt(request.getParameter("matricule")));
        auteur.setNom(request.getParameter("nom"));
        auteur.setPrenom(request.getParameter("prenom"));
        auteur.setGenre(request.getParameter("genre"));
        
        auteurDAO.updateAuteur(auteur);
    }
    
    private void deleteAuteur(HttpServletRequest request) {
        int matricule = Integer.parseInt(request.getParameter("matricule"));
        auteurDAO.deleteAuteur(matricule);
    }
}