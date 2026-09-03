package org.cliniquedigitale.controller;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.entities.User;
import org.cliniquedigitale.domaine.model.UserLoginDTO;
import org.cliniquedigitale.domaine.model.PatientCreateDTO;
import org.cliniquedigitale.domaine.model.PatientDTO;
import org.cliniquedigitale.domaine.service.UserService;
import org.cliniquedigitale.domaine.service.PatientService;
import org.cliniquedigitale.enumeration.Role;

import java.io.IOException;

@WebServlet(urlPatterns = {"/login", "/register-patient", "/logout"})
public class AuthServlet extends HttpServlet {

    @Inject
    private PatientService patientService;

    @Inject
    private UserService userService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/login":
                req.getRequestDispatcher("/WEB-INF/login.jsp").forward(req, resp);
                break;
            case "/register-patient":
                req.getRequestDispatcher("/WEB-INF/register-patient.jsp").forward(req, resp);
                break;
            case "/logout":
                handleLogout(req, resp);
                break;
            default:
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

    // 🔹 Login
    private void handleLogin(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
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
                session.setAttribute("role", user.getRole());
                Role role = user.getRole();

                switch (role) {
                    case ADMIN:
                        resp.sendRedirect(req.getContextPath() + "/admin");
                        break;
                    case STAFF:
                        resp.sendRedirect(req.getContextPath() + "/staff");
                        break;
                    case DOCTOR:
                        resp.sendRedirect(req.getContextPath() + "/availability");
                        break;
                    case PATIENT:
                        resp.sendRedirect(req.getContextPath() + "/patient/dashboard");
                        break;
                    default:
                        resp.sendRedirect(req.getContextPath() + "/login");
                }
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

    // 🔹 Registration patient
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

            HttpSession session = req.getSession(true);
            session.setAttribute("user", created);
            session.setAttribute("role", Role.PATIENT);
            session.setMaxInactiveInterval(30 * 60);

            resp.sendRedirect(req.getContextPath() + "/patient");

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de la création : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/register-patient.jsp").forward(req, resp);
        }
    }

    // 🔹 Logout
    private void handleLogout(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.invalidate(); // Détruire la session
        }
        resp.sendRedirect(req.getContextPath() + "/login"); // Redirection vers login
    }
}
