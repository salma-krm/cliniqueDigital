package org.cliniquedigitale.controller;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.entities.Appointment;
import org.cliniquedigitale.domaine.entities.User;
import org.cliniquedigitale.domaine.model.Appointment.AppointmentCreateDTO;
import org.cliniquedigitale.domaine.model.Appointment.AppointmentUpdateDTO;
import org.cliniquedigitale.domaine.model.PatientDTO;
import org.cliniquedigitale.domaine.model.doctor.DoctorDTO;
import org.cliniquedigitale.domaine.service.DoctorService;
import org.cliniquedigitale.domaine.service.PatientService;
import org.cliniquedigitale.domaine.service .AppointmentService;
import org.cliniquedigitale.enumeration.AppointmentType;
import org.cliniquedigitale.enumeration.AppointmentStatus;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet(urlPatterns = {
        "/appointment",
        "/appointment/create",
        "/appointment/update",
        "/appointment/delete",
        "/appointment/cancel",
        "/appointment/confirm",
        "/appointment/complete",
        "/mes-appointments",
})
public class AppointmentServlet extends HttpServlet {

    @Inject
    private AppointmentService appointmentService;

    @Inject
    private DoctorService doctorService;

    @Inject
    private PatientService patientService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        try {
            switch (path) {
                case "/appointment":
                    showList(req, resp);
                    break;
                case "/mes-appointments":
                    getAllAppointmentsForPatient(req, resp);
                    break;
                default:
                    resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        try {
            switch (path) {
                case "/appointment/create":
                    create(req, resp);
                    break;
                case "/appointment/update":
                    update(req, resp);
                    break;
                case "/appointment/delete":
                    delete(req, resp);
                    break;
                case "/appointment/cancel":
                    cancel(req, resp);
                    break;
                case "/appointment/confirm":
                    confirm(req, resp);
                    break;
                case "/appointment/complete":
                    complete(req, resp);
                    break;
                default:
                    resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/appointment?error=" + e.getMessage());
        }
    }


    private void showList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Appointment> appointments = appointmentService.getAll();
        List<org.cliniquedigitale.domaine.model.Appointment.AppointmentViewDTO> views = appointments.stream()
                .map(org.cliniquedigitale.domaine.model.Appointment.AppointmentViewDTO::from)
                .collect(java.util.stream.Collectors.toList());

        long total = views.size();
        long scheduled = views.stream().filter(a -> "PLANNED".equals(a.getStatus()) || "CONFIRMED".equals(a.getStatus())).count();
        long completed = views.stream().filter(a -> "DONE".equals(a.getStatus())).count();
        long cancelled = views.stream().filter(a -> "CANCELLED".equals(a.getStatus())).count();

        req.setAttribute("appointments", views);
        req.setAttribute("totalAppointments", total);
        req.setAttribute("scheduledCount", scheduled);
        req.setAttribute("completedCount", completed);
        req.setAttribute("cancelledCount", cancelled);
        req.getRequestDispatcher("/WEB-INF/views/appointment/list.jsp").forward(req, resp);
    }



    private void create(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        HttpSession session = req.getSession();
        try {
            String firstName = req.getParameter("firstName");
            String startAtParam = req.getParameter("startAt");
            String endAtParam = req.getParameter("endAt");

            if (firstName == null || firstName.isBlank()) {
                session.setAttribute("error", "Le prénom du docteur est requis.");
                resp.sendRedirect(req.getContextPath() + "/availability/search");
                return;
            }

            if (startAtParam == null || startAtParam.isBlank() || endAtParam == null || endAtParam.isBlank()) {
                session.setAttribute("error", "Les dates de début et de fin sont requises.");
                resp.sendRedirect(req.getContextPath() + "/availability/search");
                return;
            }

            LocalDateTime startAt;
            LocalDateTime endAt;
            try {
                startAt = LocalDateTime.parse(startAtParam);
                endAt = LocalDateTime.parse(endAtParam);
            } catch (Exception e) {
                session.setAttribute("error", "Le format des dates est invalide. Utilisez le format ISO (ex: 2025-10-21T15:30).");
                resp.sendRedirect(req.getContextPath() + "/availability/search");
                return;
            }

            if (endAt.isBefore(startAt)) {
                session.setAttribute("error", "La date de fin doit être postérieure à la date de début.");
                resp.sendRedirect(req.getContextPath() + "/availability/search");
                return;
            }

            User user = (User) session.getAttribute("user");
            if (user == null) {
                session.setAttribute("error", "Vous devez être connecté pour créer un rendez-vous.");
                resp.sendRedirect(req.getContextPath() + "/availability/search");
                return;
            }

            PatientDTO patient = patientService.getPatientUserId(user.getId());
            if (patient == null) {
                session.setAttribute("error", "Aucun profil patient trouvé pour cet utilisateur.");
                resp.sendRedirect(req.getContextPath() + "/availability/search");
                return;
            }

            DoctorDTO doctor = doctorService.getDoctorByName(firstName);
            if (doctor == null) {
                session.setAttribute("error", "Aucun docteur trouvé avec le nom : Dr. " + firstName);
                resp.sendRedirect(req.getContextPath() + "/availability/search");
                return;
            }

            AppointmentCreateDTO dto = new AppointmentCreateDTO();
            dto.setDoctorId(doctor.getId());
            dto.setPatientId(patient.getId());
            dto.setStartAt(startAt);
            dto.setEndAt(endAt);
            dto.setType(AppointmentType.ONLINE);

            appointmentService.create(dto);

            session.setAttribute("success", "Rendez-vous créé avec succès !");
            // Booking is a patient flow -> send the patient back to their own appointments
            // (the /appointment admin list is forbidden to the PATIENT role).
            resp.sendRedirect(req.getContextPath() + "/mes-appointments");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Erreur lors de la création du rendez-vous : " + e.getMessage());
            resp.sendRedirect(req.getContextPath() + "/availability/search");
        }
    }
    private void update(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            AppointmentUpdateDTO dto = new AppointmentUpdateDTO();
            dto.setId(Long.parseLong(req.getParameter("id")));
            dto.setStartAt(LocalDateTime.parse(req.getParameter("startAt")));
            dto.setEndAt(LocalDateTime.parse(req.getParameter("endAt")));
            dto.setType(AppointmentType.valueOf(req.getParameter("type")));
            dto.setStatus(AppointmentStatus.valueOf(req.getParameter("status")));

            String executor = req.getParameter("executor");
            if (executor != null && !executor.trim().isEmpty()) {
                dto.setExecutor(executor);
            }

            appointmentService.update(dto);

            HttpSession session = req.getSession();
            session.setAttribute("success", "Rendez-vous mis à jour avec succès !");

            resp.sendRedirect(req.getContextPath() + "/appointment");
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/appointment?error=" + e.getMessage());
        }
    }

    private void delete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            appointmentService.delete(id);

            HttpSession session = req.getSession();
            session.setAttribute("success", "Rendez-vous supprimé avec succès !");

            resp.sendRedirect(req.getContextPath() + "/appointment");
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/appointment?error=" + e.getMessage());
        }
    }

    private void cancel(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();

        // Accept either "id" (admin/staff list) or "appointmentId" (patient portal)
        String idParam = req.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            idParam = req.getParameter("appointmentId");
        }

        // Where to go back to: explicit returnUrl, else patient portal by default
        String returnUrl = req.getParameter("returnUrl");
        if (returnUrl == null || returnUrl.isBlank()) {
            returnUrl = "/mes-appointments";
        }

        try {
            if (idParam == null || idParam.isEmpty()) {
                throw new IllegalArgumentException("ID du rendez-vous manquant.");
            }
            appointmentService.cancel(Long.parseLong(idParam));
            session.setAttribute("success", "Rendez-vous annulé avec succès !");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Erreur : le rendez-vous n’a pas pu être annulé.");
        }

        resp.sendRedirect(req.getContextPath() + returnUrl);
    }


    private void confirm(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            appointmentService.confirm(id);

            HttpSession session = req.getSession();
            session.setAttribute("success", "Rendez-vous confirmé avec succès !");

            resp.sendRedirect(req.getContextPath() + "/appointment");
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/appointment?error=" + e.getMessage());
        }
    }

    private void complete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            appointmentService.complete(id);

            HttpSession session = req.getSession();
            session.setAttribute("success", "Rendez-vous complété avec succès !");

            resp.sendRedirect(req.getContextPath() + "/appointment");
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/appointment?error=" + e.getMessage());
        }
    }
    private void getAllAppointmentsForPatient(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        try {
            User user = (User) session.getAttribute("user");

            if (user == null) {
                session.setAttribute("error", "Veuillez vous connecter pour consulter vos rendez-vous.");
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }
            PatientDTO patient = patientService.getPatientUserId(user.getId());
            List<Appointment> appointments = appointmentService.getByPatientId(patient.getId());

            if (appointments == null || appointments.isEmpty()) {
                req.setAttribute("message", "Aucun rendez-vous trouvé.");
            } else {
                req.setAttribute("appointments", appointments);
            }

            req.getRequestDispatcher("/WEB-INF/appointments.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Erreur lors du chargement des rendez-vous : " + e.getMessage());
            resp.sendRedirect(req.getContextPath() + "/patient/dashboard");
        }
    }

}