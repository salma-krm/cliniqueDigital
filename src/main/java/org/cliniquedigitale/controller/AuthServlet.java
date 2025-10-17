package org.cliniquedigitale.controller;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.model.UserLoginDTO;
import org.cliniquedigitale.domaine.model.PatientCreateDTO;
import org.cliniquedigitale.domaine.model.PatientDTO;
import org.cliniquedigitale.domaine.entities.User;
import org.cliniquedigitale.domaine.service.UserService;
import org.cliniquedigitale.domaine.service.PatientService;

import java.io.IOException;

@WebServlet(urlPatterns = {"/login", "/register-patient"})
public class AuthServlet extends HttpServlet {
@Inject
   private PatientService patientService ;
@Inject
    private  UserService userService ;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/login".equals(path)) {
            req.getRequestDispatcher("/WEB-INF/login.jsp").forward(req, resp);
        } else if ("/register-patient".equals(path)) {
            req.getRequestDispatcher("/WEB-INF/register-patient.jsp").forward(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/login".equals(path)) {
            handleLogin(req, resp);
        } else if ("/register-patient".equals(path)) {
            handleRegister(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || email.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            req.setAttribute("error", "Veuillez remplir tous les champs.");
            req.getRequestDispatcher("/WEB-INF/login.jsp").forward(req, resp);
            return;
        }

        UserLoginDTO dto = new UserLoginDTO(email.trim(), password);

        try {
            User user = userService.login(dto);
            if (user != null) {
                HttpSession session = req.getSession(true);
                session.setAttribute("user", user);
                resp.sendRedirect(req.getContextPath() + "/patient");
            } else {
                req.setAttribute("error", "Email ou mot de passe incorrect !");
                req.getRequestDispatcher("/WEB-INF/login.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de la connexion : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/login.jsp").forward(req, resp);
        }
    }

    private void handleRegister(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            PatientCreateDTO dto = new PatientCreateDTO();
            dto.setFirstName(req.getParameter("firstName"));
            dto.setLastName(req.getParameter("lastName"));
            dto.setEmail(req.getParameter("email"));
            dto.setPassword(req.getParameter("password"));
            dto.setCin(req.getParameter("cin"));
            dto.setBirthDate(req.getParameter("birthDate"));
            dto.setSex(req.getParameter("sex"));
            dto.setPhone(req.getParameter("phone"));
            dto.setAddress(req.getParameter("address"));
            dto.setBlood(req.getParameter("blood"));

            PatientDTO created = patientService.createPatient(dto);

            req.setAttribute("success", "Patient créé avec succès !");
            req.setAttribute("user", created);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de la création : " + e.getMessage());
        }

        req.getRequestDispatcher("/WEB-INF/register-patient.jsp").forward(req, resp);
    }
}
