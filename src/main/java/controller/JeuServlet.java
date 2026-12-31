package controller;

import model.JeuBean;
import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/jeu")
public class JeuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Créer une nouvelle partie
        JeuBean jeu = new JeuBean();

        // Enregistrer le jeu dans la session
        request.getSession().setAttribute("jeu", jeu);

        // Afficher la page du jeu
        request.getRequestDispatcher("/WEB-INF/views/jeu.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Récupérer le jeu depuis la session
        JeuBean jeu = (JeuBean) session.getAttribute("jeu");

        if (jeu == null) {
            response.sendRedirect(request.getContextPath() + "/jeu");
            return;
        }

        // Récupérer et valider le nombre saisi
        try {
            int nombre = Integer.parseInt(
                request.getParameter("nombre")
            );

            if (nombre < 1 || nombre > 100) {
                request.setAttribute("erreur",
                    "Veuillez saisir un nombre entre 1 et 100.");
            } else {
                jeu.verifierNombre(nombre);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("erreur",
                "Veuillez saisir un nombre valide.");
        }

        // Choisir la page à afficher
        String page;

        if (jeu.isGagne()) {
            page = "felicitations.jsp";
        } else if (jeu.isPerdu()) {
            page = "echec.jsp";
        } else {
            page = "jeu.jsp";
        }

        request.getRequestDispatcher("/WEB-INF/views/" + page)
               .forward(request, response);
    }
}