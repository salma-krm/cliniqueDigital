package org.cliniquedigitale.controller;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.service.AppointmentService;
import org.cliniquedigitale.domaine.service.DepartementService;
import org.cliniquedigitale.domaine.service.DoctorService;
import org.cliniquedigitale.domaine.service.PatientService;
import org.cliniquedigitale.domaine.service.SpecialityService;
import org.cliniquedigitale.domaine.service.StaffService;
import org.cliniquedigitale.enumeration.Role;

import java.io.IOException;

@WebServlet(urlPatterns = {"/admin", "/dashboard"})
public class AdminServlet extends HttpServlet {

    @Inject
    private PatientService patientService;

    @Inject
    private DoctorService doctorService;

    @Inject
    private StaffService staffService;

    @Inject
    private DepartementService departementService;

    @Inject
    private SpecialityService specialityService;

    @Inject
    private AppointmentService appointmentService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 🔒 Only an authenticated ADMIN can access the admin area
        HttpSession session = req.getSession(false);
        Object role = (session != null) ? session.getAttribute("role") : null;
        if (role != Role.ADMIN) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            req.setAttribute("totalPatients", patientService.getAllPatients().size());
            req.setAttribute("totalDoctors", doctorService.getAllDoctors().size());
            req.setAttribute("totalStaff", staffService.getAll().size());
            req.setAttribute("totalDepartments", departementService.getAll().size());
            req.setAttribute("totalSpecialities", specialityService.getAll().size());
            req.setAttribute("totalAppointments", appointmentService.getAll().size());
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors du chargement des statistiques : " + e.getMessage());
        }

        req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, resp);
    }
}
