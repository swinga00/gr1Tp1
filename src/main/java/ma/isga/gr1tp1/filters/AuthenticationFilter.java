package ma.isga.gr1tp1.filters;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession();
        String path = req.getServletPath();

        // 1. On laisse passer l'accès à la page de login, au logout et aux ressources (CSS/JS)
        if (path.equals("/login") || path.equals("/logout") || path.endsWith(".css") || path.endsWith(".js") || path.endsWith("login.jsp")) {
            chain.doFilter(request, response);
            return;
        }

        // 2. Si l'utilisateur n'est pas connecté, on le redirige vers /login (et PAS /LoginServlet)
        if (session.getAttribute("user") == null) {
            res.sendRedirect(req.getContextPath() + "/login");
        } else {
            chain.doFilter(request, response);
        }
    }
}