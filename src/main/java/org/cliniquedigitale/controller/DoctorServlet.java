package org.cliniquedigitale.controller;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.model.doctor.DoctorCreateDTO;
import org.cliniquedigitale.domaine.model.doctor.DoctorDTO;
import org.cliniquedigitale.domaine.model.doctor.DoctorUpdateDTO;
import org.cliniquedigitale.domaine.model.speciality.SpecialityDTO;
import org.cliniquedigitale.domaine.service.DoctorService;
import org.cliniquedigitale.domaine.service.SpecialityService;

import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/doctor", "/doctor/create", "/doctor/update", "/doctor/delete"})
public class DoctorServlet extends HttpServlet {

    @Inject
    private DoctorService doctorService;

    @Inject
    private SpecialityService specialityService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getServletPath();

        switch (path) {
            case "/doctor":
                showDoctorList(req, resp);
                break;
            case "/doctor/create":
                showCreateForm(req, resp);
                break;
            case "/doctor/update":
                showUpdateForm(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getServletPath();

        switch (path) {
            case "/doctor/create":
                createDoctor(req, resp);
                break;
            case "/doctor/update":
                updateDoctor(req, resp);
                break;
            case "/doctor/delete":
                deleteDoctor(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    /** ==============================
     *   Lister les docteurs
     *  ============================== */
    private void showDoctorList(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<DoctorDTO> doctors = doctorService.getAllDoctors();
            List<SpecialityDTO> specialities = specialityService.getAll();
           System.out.println(doctors);
            req.setAttribute("doctors", doctors);
            req.setAttribute("specialities", specialities);
            req.setAttribute("totalDoctors", doctors.size());

            req.getRequestDispatcher("/WEB-INF/views/doctor/doctor.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "❌ Erreur lors du chargement des docteurs : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
        }
    }

    /** ==============================
     *   Afficher formulaire création
     *  ============================== */
    private void showCreateForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<SpecialityDTO> specialities = specialityService.getAll();
        req.setAttribute("specialities", specialities);
        req.getRequestDispatcher("/WEB-INF/views/doctor/create.jsp").forward(req, resp);
    }

    /** ==============================
     *   Créer un docteur
     *  ============================== */
    private void createDoctor(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            DoctorCreateDTO dto = buildDoctorCreateDTO(req);
            doctorService.createDoctor(dto);

            req.setAttribute("success", "✅ Docteur créé avec succès !");
            showDoctorList(req, resp);
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", "⚠️ " + e.getMessage());
            showCreateForm(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "❌ Erreur lors de la création du docteur : " + e.getMessage());
            showCreateForm(req, resp);
        }
    }

    /** ==============================
     *   Afficher formulaire mise à jour
     *  ============================== */
    private void showUpdateForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            DoctorDTO doctor = doctorService.getDoctorById(id);

            if (doctor == null) {
                resp.sendRedirect(req.getContextPath() + "/doctor");
                return;
            }

            req.setAttribute("doctor", doctor);
            req.setAttribute("specialities", specialityService.getAll());
            req.getRequestDispatcher("/WEB-INF/views/doctor/update.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "❌ Erreur lors du chargement du docteur : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
        }
    }

    /** ==============================
     *   Mettre à jour un docteur
     *  ============================== */
    private void updateDoctor(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            DoctorUpdateDTO dto = buildDoctorUpdateDTO(req);
            doctorService.updateDoctor(id, dto);

            req.getSession().setAttribute("success", "✅ Docteur mis à jour avec succès !");
            resp.sendRedirect(req.getContextPath() + "/doctor");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "❌ Erreur lors de la mise à jour : " + e.getMessage());
            showUpdateForm(req, resp);
        }
    }

    /** ==============================
     *   Supprimer un docteur
     *  ============================== */
    private void deleteDoctor(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        try {
            Long id = Long.parseLong(req.getParameter("id"));
            doctorService.deleteDoctor(id);

            req.getSession().setAttribute("success", "🗑️ Docteur supprimé avec succès !");
            resp.sendRedirect(req.getContextPath() + "/doctor");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "❌ Erreur lors de la suppression : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
        }
    }

    /** ==============================
     *   Build DTO création
     *  ============================== */
    private DoctorCreateDTO buildDoctorCreateDTO(HttpServletRequest req) {
        DoctorCreateDTO dto = new DoctorCreateDTO();
        dto.setFirstName(req.getParameter("firstName"));
        dto.setLastName(req.getParameter("lastName"));
        dto.setEmail(req.getParameter("email"));
        dto.setPassword(req.getParameter("password"));
        dto.setRegistration(req.getParameter("registration"));
        dto.setTitle(req.getParameter("title"));

        String specialityParam = req.getParameter("specialityId");
        if (specialityParam != null && !specialityParam.isEmpty()) {
            dto.setSpecialityId(Long.parseLong(specialityParam));
        }
        return dto;
    }

    /** ==============================
     *   Build DTO mise à jour
     *  ============================== */
    private DoctorUpdateDTO buildDoctorUpdateDTO(HttpServletRequest req) {
        DoctorUpdateDTO dto = new DoctorUpdateDTO();
        dto.setFirstName(req.getParameter("firstName"));
        dto.setLastName(req.getParameter("lastName"));
        dto.setEmail(req.getParameter("email"));
        dto.setRegistration(req.getParameter("registration"));
        dto.setTitle(req.getParameter("title"));
        dto.setPassword(req.getParameter("password"));

        String specialityParam = req.getParameter("specialityId");
        if (specialityParam != null && !specialityParam.isEmpty()) {
            dto.setSpecialityId(Long.parseLong(specialityParam));
        }
        return dto;
    }
}
