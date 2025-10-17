package org.cliniquedigitale.controller;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.entities.Department;
import org.cliniquedigitale.domaine.model.departement.DepartementDTO;
import org.cliniquedigitale.domaine.model.speciality.*;
import org.cliniquedigitale.domaine.service.DepartementService;
import org.cliniquedigitale.domaine.service.SpecialityService;

import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/speciality", "/speciality/create", "/speciality/update", "/speciality/delete"})
public class SpecialityServlet extends HttpServlet {

    @Inject
    private SpecialityService specialityService;

    @Inject
    private DepartementService departementService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        switch (path) {
            case "/speciality":
                showSpecialityList(req, resp);
                break;
            case "/speciality/create":
                showCreateForm(req, resp);
                break;
            case "/speciality/update":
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
            case "/speciality/create":
                createSpeciality(req, resp);
                break;
            case "/speciality/update":
                updateSpeciality(req, resp);
                break;
            case "/speciality/delete":
                deleteSpeciality(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    private void showSpecialityList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<SpecialityDTO> specialities = specialityService.getAll(); // DTO
        List<DepartementDTO> departments = departementService.getAll();
        req.setAttribute("specialities", specialities);
        req.setAttribute("departments", departments);
        req.getRequestDispatcher("/WEB-INF/views/speciality/list.jsp").forward(req, resp);
    }

    private void showCreateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("departments", departementService.getAll());
        req.getRequestDispatcher("/WEB-INF/views/speciality/create.jsp").forward(req, resp);
    }

    private void createSpeciality(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        SpecialityCreateDTO dto = new SpecialityCreateDTO();
        dto.setName(req.getParameter("name"));
        dto.setCode(req.getParameter("code"));
        dto.setDescription(req.getParameter("description"));
        dto.setDepartmentId(Long.parseLong(req.getParameter("departmentId")));

        specialityService.create(dto);

        resp.sendRedirect(req.getContextPath() + "/speciality");
    }

    private void showUpdateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        SpecialityDTO speciality = specialityService.getById(id);

        req.setAttribute("speciality", speciality);
        req.setAttribute("departments", departementService.getAll());
        req.getRequestDispatcher("/WEB-INF/views/speciality/update.jsp").forward(req, resp);
    }

    private void updateSpeciality(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        SpecialityUpdateDTO dto = new SpecialityUpdateDTO();
        dto.setId(Long.parseLong(req.getParameter("id")));
        dto.setName(req.getParameter("name"));
        dto.setCode(req.getParameter("code"));
        dto.setDescription(req.getParameter("description"));
        dto.setDepartmentId(Long.parseLong(req.getParameter("departmentId")));

        specialityService.update(dto);

        resp.sendRedirect(req.getContextPath() + "/speciality");
    }

    private void deleteSpeciality(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        specialityService.delete(id);
        resp.sendRedirect(req.getContextPath() + "/speciality");
    }
}
