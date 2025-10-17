package org.cliniquedigitale.controller;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.model.availability.*;
import org.cliniquedigitale.domaine.model.doctor.DoctorDTO;
import org.cliniquedigitale.domaine.service.AvailabilityService;
import org.cliniquedigitale.domaine.service.DoctorService;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

@WebServlet(urlPatterns = {"/availability", "/availability/create", "/availability/update", "/availability/delete"})
public class AvailabilityServlet extends HttpServlet {

    @Inject
    private AvailabilityService availabilityService;

    @Inject
    private DoctorService doctorService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/availability":
                showAvailabilityList(req, resp);
                break;
            case "/availability/create":
                showCreateForm(req, resp);
                break;
            case "/availability/update":
                showUpdateForm(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/availability/create":
                createAvailability(req, resp);
                break;
            case "/availability/update":
                updateAvailability(req, resp);
                break;
            case "/availability/delete":
                deleteAvailability(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    // ====== Afficher toutes les disponibilités ======
    private void showAvailabilityList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<AvailabilityDTO> availabilities = availabilityService.getAll();
        List<DoctorDTO> doctors = doctorService.getAllDoctors();

        req.setAttribute("availabilities", availabilities);
        req.setAttribute("doctors", doctors);
        req.getRequestDispatcher("/WEB-INF/views/availability/list.jsp").forward(req, resp);
    }

    // ====== Formulaire création ======
    private void showCreateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("doctors", doctorService.getAllDoctors());
        req.getRequestDispatcher("/WEB-INF/views/availability/create.jsp").forward(req, resp);
    }

    // ====== Créer une disponibilité ======
    private void createAvailability(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            AvailabilityCreateDTO dto = new AvailabilityCreateDTO();
            dto.setDay(LocalDate.parse(req.getParameter("day")));
            dto.setStartTime(LocalTime.parse(req.getParameter("startTime")));
            dto.setEndTime(LocalTime.parse(req.getParameter("endTime")));
            dto.setStatus(req.getParameter("status"));
            dto.setDoctorId(Long.parseLong(req.getParameter("doctorId")));

            availabilityService.create(dto);
            resp.sendRedirect(req.getContextPath() + "/availability");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.setAttribute("doctors", doctorService.getAllDoctors());
            req.getRequestDispatcher("/WEB-INF/views/availability/create.jsp").forward(req, resp);
        }
    }

    // ====== Formulaire mise à jour ======
    private void showUpdateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            AvailabilityDTO availability = availabilityService.findById(id);

            req.setAttribute("availability", availability);
            req.setAttribute("doctors", doctorService.getAllDoctors());
            req.getRequestDispatcher("/WEB-INF/views/availability/update.jsp").forward(req, resp);
        } catch (Exception e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Disponibilité introuvable.");
        }
    }

    // ====== Mettre à jour une disponibilité ======
    private void updateAvailability(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            AvailabilityUpdateDTO dto = new AvailabilityUpdateDTO();
            dto.setId(Long.parseLong(req.getParameter("id")));
            dto.setDay(LocalDate.parse(req.getParameter("day")));
            dto.setStartTime(LocalTime.parse(req.getParameter("startTime")));
            dto.setEndTime(LocalTime.parse(req.getParameter("endTime")));
            dto.setStatus(req.getParameter("status"));
            dto.setDoctorId(Long.parseLong(req.getParameter("doctorId")));

            availabilityService.update(dto);
            resp.sendRedirect(req.getContextPath() + "/availability");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.setAttribute("doctors", doctorService.getAllDoctors());
            req.getRequestDispatcher("/WEB-INF/views/availability/update.jsp").forward(req, resp);
        }
    }

    // ====== Supprimer une disponibilité ======
    private void deleteAvailability(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            availabilityService.delete(id);
            resp.sendRedirect(req.getContextPath() + "/availability");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Erreur lors de la suppression de la disponibilité.");
        }
    }
}
