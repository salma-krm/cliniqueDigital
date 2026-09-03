package org.cliniquedigitale.controller;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.entities.User;
import org.cliniquedigitale.domaine.model.availability.*;
import org.cliniquedigitale.domaine.model.doctor.DoctorDTO;
import org.cliniquedigitale.domaine.service.AvailabilityService;
import org.cliniquedigitale.domaine.service.DoctorService;
import org.cliniquedigitale.domaine.service.SpecialityService;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeParseException;
import java.util.List;
import java.util.Map;

@ApplicationScoped
@WebServlet(urlPatterns = {
        "/availability",
        "/availability/create",
        "/availability/update",
        "/availability/delete",
        "/availability/search"
})
public class AvailabilityServlet extends HttpServlet {

    @Inject
    private AvailabilityService availabilityService;

    @Inject
    private DoctorService doctorService;

    @Inject
    private SpecialityService specialityService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath();

        if (!path.equals("/availability/search")) {
            DoctorDTO doctor = getDoctorFromSession(req);
            if (doctor == null) {
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }
            switch (path) {
                case "/availability":
                    showAvailabilityList(req, resp, doctor);
                    break;
                case "/availability/create":
                    showCreateForm(req, resp, doctor);
                    break;
                case "/availability/update":
                    showUpdateForm(req, resp, doctor);
                    break;
                default:
                    resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } else {
            searchAvailability(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        DoctorDTO doctor = getDoctorFromSession(req);
        if (doctor == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String path = req.getServletPath();

        switch (path) {
            case "/availability/create":
                createAvailability(req, resp, doctor);
                break;
            case "/availability/update":
                updateAvailability(req, resp, doctor);
                break;
            case "/availability/delete":
                deleteAvailability(req, resp, doctor);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private DoctorDTO getDoctorFromSession(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return null;
        User user = (User) session.getAttribute("user");
        if (user == null) return null;
        try {
            DoctorDTO doctorDTO = doctorService.getDoctorByUserId(user.getId());
            session.setAttribute("doctor", doctorDTO);
            return doctorDTO;
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    private void showAvailabilityList(HttpServletRequest req, HttpServletResponse resp, DoctorDTO doctor)
            throws ServletException, IOException {
        try {
            List<AvailabilityDTO> availabilities = availabilityService.getAllByDoctor(doctor.getId());
            req.setAttribute("availabilities", availabilities);
            req.setAttribute("doctor", doctor);
            HttpSession session = req.getSession(false);
            if (session != null && session.getAttribute("success") != null) {
                req.setAttribute("success", session.getAttribute("success"));
                session.removeAttribute("success");
            }
            req.getRequestDispatcher("/WEB-INF/views/availability/list.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Erreur: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/availability/list.jsp").forward(req, resp);
        }
    }

    private void showCreateForm(HttpServletRequest req, HttpServletResponse resp, DoctorDTO doctor)
            throws ServletException, IOException {
        req.setAttribute("doctor", doctor);
        req.getRequestDispatcher("/WEB-INF/views/availability/create.jsp").forward(req, resp);
    }

    private void createAvailability(HttpServletRequest req, HttpServletResponse resp, DoctorDTO doctor)
            throws ServletException, IOException {
        try {
            AvailabilityCreateDTO dto = new AvailabilityCreateDTO();
            dto.setDay(LocalDate.parse(req.getParameter("day")));
            dto.setStartTime(LocalTime.parse(req.getParameter("startTime")));
            dto.setEndTime(LocalTime.parse(req.getParameter("endTime")));
            dto.setStatus(req.getParameter("status"));
            dto.setDoctorId(doctor.getId());
            availabilityService.create(dto, doctor.getId());
            HttpSession session = req.getSession();
            session.setAttribute("success", "Disponibilité créée avec succès !");
            resp.sendRedirect(req.getContextPath() + "/availability");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/availability/create.jsp").forward(req, resp);
        }
    }

    private void showUpdateForm(HttpServletRequest req, HttpServletResponse resp, DoctorDTO doctor)
            throws ServletException, IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            AvailabilityDTO availability = availabilityService.findById(id, doctor.getId());
            if (availability == null) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Disponibilité introuvable");
                return;
            }
            req.setAttribute("availability", availability);
            req.getRequestDispatcher("/WEB-INF/views/availability/list.jsp").forward(req, resp);
        } catch (Exception e) {
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, e.getMessage());
        }
    }

    private void updateAvailability(HttpServletRequest req, HttpServletResponse resp, DoctorDTO doctor)
            throws ServletException, IOException {
        try {
            AvailabilityUpdateDTO dto = new AvailabilityUpdateDTO();
            dto.setId(Long.parseLong(req.getParameter("id")));
            dto.setDay(LocalDate.parse(req.getParameter("day")));
            dto.setStartTime(LocalTime.parse(req.getParameter("startTime")));
            dto.setEndTime(LocalTime.parse(req.getParameter("endTime")));
            dto.setStatus(req.getParameter("status"));
            dto.setDoctorId(doctor.getId());
            availabilityService.update(dto, doctor.getId());
            HttpSession session = req.getSession();
            session.setAttribute("success", "Disponibilité mise à jour avec succès !");
            resp.sendRedirect(req.getContextPath() + "/availability");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/availability/list.jsp").forward(req, resp);
        }
    }

    private void deleteAvailability(HttpServletRequest req, HttpServletResponse resp, DoctorDTO doctor)
            throws IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            availabilityService.delete(id, doctor.getId());
            HttpSession session = req.getSession();
            session.setAttribute("success", "Disponibilité supprimée avec succès !");
            resp.sendRedirect(req.getContextPath() + "/availability");
        } catch (Exception e) {
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, e.getMessage());
        }
    }

    private void searchAvailability(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            // Specialities for the dropdown filter
            req.setAttribute("specialities", specialityService.getAll());

            String name = req.getParameter("name");
            String dateParam = req.getParameter("date");

            boolean noSubmission = (name == null || name.trim().isEmpty())
                    && (dateParam == null || dateParam.trim().isEmpty());
            if (noSubmission) {
                // Initial page load — just render the search form, no error.
                req.getRequestDispatcher("/WEB-INF/views/availability/search.jsp").forward(req, resp);
                return;
            }
            if (name == null || name.trim().isEmpty() || dateParam == null || dateParam.trim().isEmpty()) {
                req.setAttribute("error", "Veuillez sélectionner une spécialité et une date valides.");
                req.getRequestDispatcher("/WEB-INF/views/availability/search.jsp").forward(req, resp);
                return;
            }
            LocalDate date;
            try {
                date = LocalDate.parse(dateParam);
            } catch (DateTimeParseException e) {
                req.setAttribute("error", "Format de date invalide !");
                req.getRequestDispatcher("/WEB-INF/views/availability/search.jsp").forward(req, resp);
                return;
            }
            Map<DoctorDTO, List<LocalTime>> doctorsWithSlots =
                    availabilityService.getDoctorsWithAvailabilityBySpeciality(name, date);
            req.setAttribute("doctorsWithSlots", doctorsWithSlots);
            req.setAttribute("searchedName", name);
            req.setAttribute("searchedDate", dateParam);
            req.getRequestDispatcher("/WEB-INF/views/availability/search.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Erreur lors de la recherche : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/availability/search.jsp").forward(req, resp);
        }
    }
}
