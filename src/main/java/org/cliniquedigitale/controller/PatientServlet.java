package org.cliniquedigitale.controller;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.model.PatientCreateDTO;
import org.cliniquedigitale.domaine.model.UpdateDTO;
import org.cliniquedigitale.domaine.model.PatientDTO;
import org.cliniquedigitale.domaine.service.PatientService;

import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/patient", "/patient/create", "/patient/update", "/patient/delete","/patient/dashboard"})
public class PatientServlet extends HttpServlet {
    @Inject
    private PatientService patientService;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        switch (path) {
            case "/patient":
                showDashboard(req, resp);
                break;
            case "/patient/create":
                showCreateForm(req, resp);
                break;
            case "/patient/update":
                showUpdateForm(req, resp);
                break;
            case "/patient/dashboard":
                showDashboardPatient(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        switch (path) {
            case "/patient/create":
                createPatient(req, resp);
                break;
            case "/patient/update":
                updatePatient(req, resp);
                break;
            case "/patient/delete":
                deletePatient(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showDashboard(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<PatientDTO> patients = patientService.getAllPatients();
            long maleCount = patients.stream().filter(p -> "M".equalsIgnoreCase(p.getSex())).count();
            long femaleCount = patients.stream().filter(p -> "F".equalsIgnoreCase(p.getSex())).count();
            java.time.YearMonth currentMonth = java.time.YearMonth.now();
            long newPatients = patients.stream()
                    .filter(p -> p.getCreatedAt() != null
                            && java.time.YearMonth.from(p.getCreatedAt()).equals(currentMonth))
                    .count();

            req.setAttribute("patients", patients);
            req.setAttribute("totalPatients", patients.size());
            req.setAttribute("maleCount", maleCount);
            req.setAttribute("femaleCount", femaleCount);
            req.setAttribute("newPatients", newPatients);
            req.getRequestDispatcher("/WEB-INF/views/patient/patient-dashboard.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors du chargement du dashboard : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
        }

    }

    private void showCreateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/patient/patient-create.jsp").forward(req, resp);
    }

    private void showUpdateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            resp.sendRedirect(req.getContextPath() + "/patient");
            return;
        }
        try {
            Long id = Long.parseLong(idParam);
            PatientDTO patient = patientService.getPatientById(id);
            if (patient == null) {
                resp.sendRedirect(req.getContextPath() + "/patient");
                return;
            }
            req.setAttribute("patient", patient);
            req.getRequestDispatcher("/WEB-INF/views/patient/patient-update.jsp").forward(req, resp);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/patient");
        }
    }

    private void createPatient(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            PatientCreateDTO dto = buildPatientCreateDTO(req);
            patientService.createPatient(dto);
            req.getSession().setAttribute("message", "Patient créé avec succès");
            resp.sendRedirect(req.getContextPath() + "/patient");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de la création du patient : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/patient/patient-create.jsp").forward(req, resp);
        }
    }

    private void updatePatient(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            resp.sendRedirect(req.getContextPath() + "/patient");
            return;
        }
        try {
            Long id = Long.parseLong(idParam);
            PatientDTO existing = patientService.getPatientById(id);
            if (existing == null) {
                req.setAttribute("error", "Patient non trouvé");
                req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
                return;
            }
            UpdateDTO dto = buildPatientUpdateDTO(req);
            patientService.updatePatient(id, dto);
            req.getSession().setAttribute("message", "Patient mis à jour avec succès");
            resp.sendRedirect(req.getContextPath() + "/patient");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de la mise à jour du patient : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/patient/patient-update.jsp").forward(req, resp);
        }
    }

    private void deletePatient(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            resp.sendRedirect(req.getContextPath() + "/patient");
            return;
        }
        try {
            Long id = Long.parseLong(idParam);
            patientService.deletePatient(id);
            req.getSession().setAttribute("message", "Patient supprimé avec succès");
            resp.sendRedirect(req.getContextPath() + "/patient");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de la suppression du patient : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
        }
    }

    private PatientCreateDTO buildPatientCreateDTO(HttpServletRequest req) {
        PatientCreateDTO dto = new PatientCreateDTO();
        dto.setFirstName(req.getParameter("firstName"));
        dto.setLastName(req.getParameter("lastName"));
        dto.setEmail(req.getParameter("email"));
        dto.setCin(req.getParameter("cin"));
        dto.setBirthDate(req.getParameter("birthDate"));
        dto.setSex(req.getParameter("sex"));
        dto.setPhone(req.getParameter("phone"));
        dto.setAddress(req.getParameter("address"));
        dto.setBlood(req.getParameter("blood"));
        dto.setPassword(req.getParameter("password"));
        return dto;
    }

    private UpdateDTO buildPatientUpdateDTO(HttpServletRequest req) {
        UpdateDTO dto = new UpdateDTO();
        dto.setFirstName(req.getParameter("firstName"));
        dto.setLastName(req.getParameter("lastName"));
        dto.setEmail(req.getParameter("email"));
        dto.setCin(req.getParameter("cin"));
        dto.setBirthDate(req.getParameter("birthDate"));
        dto.setSex(req.getParameter("sex"));
        dto.setPhone(req.getParameter("phone"));
        dto.setAddress(req.getParameter("address"));
        dto.setBlood(req.getParameter("blood"));
        dto.setPassword(req.getParameter("password")); // إن أردت تحديث كلمة المرور
        return dto;
    }
    private void showDashboardPatient(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/patient/dashboard.jsp").forward(req, resp);
    }

}
