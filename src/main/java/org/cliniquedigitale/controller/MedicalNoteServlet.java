package org.cliniquedigitale.controller;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.entities.User;
import org.cliniquedigitale.domaine.model.Appointment.AppointmentViewDTO;
import org.cliniquedigitale.domaine.model.MedicalNoteViewDTO;
import org.cliniquedigitale.domaine.model.doctor.DoctorDTO;
import org.cliniquedigitale.domaine.service.AppointmentService;
import org.cliniquedigitale.domaine.service.DoctorService;
import org.cliniquedigitale.domaine.service.MedicalNoteService;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet(urlPatterns = {
        "/medical-note",
        "/medical-note/create",
        "/medical-note/update",
        "/medical-note/lock",
        "/medical-note/delete"
})
public class MedicalNoteServlet extends HttpServlet {

    @Inject
    private MedicalNoteService medicalNoteService;

    @Inject
    private AppointmentService appointmentService;

    @Inject
    private DoctorService doctorService;

    private DoctorDTO getDoctorFromSession(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return null;
        User user = (User) session.getAttribute("user");
        if (user == null) return null;
        try {
            return doctorService.getDoctorByUserId(user.getId());
        } catch (Exception e) {
            return null;
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        DoctorDTO doctor = getDoctorFromSession(req);
        if (doctor == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        if (!"/medical-note".equals(req.getServletPath())) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        try {
            List<MedicalNoteViewDTO> notes = medicalNoteService.getByDoctor(doctor.getId()).stream()
                    .map(MedicalNoteViewDTO::from).collect(Collectors.toList());
            List<AppointmentViewDTO> appointments = appointmentService.getByDoctorId(doctor.getId()).stream()
                    .map(AppointmentViewDTO::from).collect(Collectors.toList());

            req.setAttribute("doctor", doctor);
            req.setAttribute("notes", notes);
            req.setAttribute("appointments", appointments);
            req.setAttribute("totalNotes", notes.size());
            req.setAttribute("lockedNotes", notes.stream().filter(MedicalNoteViewDTO::isLocked).count());
            req.getRequestDispatcher("/WEB-INF/views/medical-note/list.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors du chargement des notes : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/medical-note/list.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        DoctorDTO doctor = getDoctorFromSession(req);
        if (doctor == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        HttpSession session = req.getSession();
        String path = req.getServletPath();
        try {
            switch (path) {
                case "/medical-note/create":
                    medicalNoteService.create(doctor.getId(),
                            parseLong(req.getParameter("appointmentId")),
                            req.getParameter("content"),
                            "on".equalsIgnoreCase(req.getParameter("locked")) || "true".equalsIgnoreCase(req.getParameter("locked")));
                    session.setAttribute("success", "Note médicale créée avec succès !");
                    break;
                case "/medical-note/update":
                    medicalNoteService.update(parseLong(req.getParameter("id")), doctor.getId(),
                            req.getParameter("content"),
                            "on".equalsIgnoreCase(req.getParameter("locked")) || "true".equalsIgnoreCase(req.getParameter("locked")));
                    session.setAttribute("success", "Note médicale mise à jour avec succès !");
                    break;
                case "/medical-note/lock":
                    medicalNoteService.lock(parseLong(req.getParameter("id")), doctor.getId());
                    session.setAttribute("success", "Note verrouillée.");
                    break;
                case "/medical-note/delete":
                    medicalNoteService.delete(parseLong(req.getParameter("id")), doctor.getId());
                    session.setAttribute("success", "Note médicale supprimée.");
                    break;
                default:
                    resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                    return;
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/medical-note");
    }

    private Long parseLong(String s) {
        if (s == null || s.isBlank()) return null;
        return Long.parseLong(s.trim());
    }
}
