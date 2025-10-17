package org.cliniquedigitale.controller;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.model.departement.DepartementCreateDTO;
import org.cliniquedigitale.domaine.model.departement.DepartementDTO;
import org.cliniquedigitale.domaine.service.DepartementService;

import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/department", "/department/create", "/department/update", "/department/delete"})
public class DepartementServlet extends HttpServlet {

    @Inject
    private DepartementService departementService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        switch (path) {
            case "/department":
                showDashboard(req, resp);
                break;
            case "/department/create":
                showCreateForm(req, resp);
                break;
            case "/department/update":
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
            case "/department/create":
                createDepartment(req, resp);
                break;
            case "/department/update":
                updateDepartment(req, resp);
                break;
            case "/department/delete":
                deleteDepartment(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showDashboard(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<DepartementDTO> departments = departementService.getAll();
        req.setAttribute("departments", departments);
        req.setAttribute("totalDepartments", departments.size());
        req.getRequestDispatcher("/WEB-INF/views/department/department-dashboard.jsp").forward(req, resp);
    }

    private void showCreateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/department/department-create.jsp").forward(req, resp);
    }

    private void showUpdateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            resp.sendRedirect(req.getContextPath() + "/department");
            return;
        }
        try {
            Long id = Long.parseLong(idParam);
            DepartementDTO department = departementService.getById(id);
            if (department == null) {
                resp.sendRedirect(req.getContextPath() + "/department");
                return;
            }
            req.setAttribute("department", department);
            req.getRequestDispatcher("/WEB-INF/views/department/department-update.jsp").forward(req, resp);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/department");
        }
    }

    private void createDepartment(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            DepartementCreateDTO createDTO = buildCreateDTO(req);
            departementService.create(createDTO);
            req.getSession().setAttribute("message", "Département créé avec succès");
            resp.sendRedirect(req.getContextPath() + "/department");
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/department/department-create.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de la création du département : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/department/department-create.jsp").forward(req, resp);
        }
    }

    private void updateDepartment(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            resp.sendRedirect(req.getContextPath() + "/department");
            return;
        }
        try {
            Long id = Long.parseLong(idParam);
            DepartementDTO existing = departementService.getById(id);
            if (existing == null) {
                req.setAttribute("error", "Département non trouvé");
                req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
                return;
            }

            DepartementDTO updateDTO = buildUpdateDTO(req, id);
            departementService.update(updateDTO);
            req.getSession().setAttribute("message", "Département mis à jour avec succès");
            resp.sendRedirect(req.getContextPath() + "/department");
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/department/department-update.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de la mise à jour du département : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/department/department-update.jsp").forward(req, resp);
        }
    }

    private void deleteDepartment(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            resp.sendRedirect(req.getContextPath() + "/department");
            return;
        }
        try {
            Long id = Long.parseLong(idParam);
            departementService.delete(id);
            req.getSession().setAttribute("message", "Département supprimé avec succès");
            resp.sendRedirect(req.getContextPath() + "/department");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de la suppression du département : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
        }
    }

    private DepartementCreateDTO buildCreateDTO(HttpServletRequest req) {
        String code = req.getParameter("code");
        String name = req.getParameter("name");
        String description = req.getParameter("description");

        if (code == null || code.trim().isEmpty()) {
            throw new IllegalArgumentException("Le code du département est obligatoire !");
        }
        if (name == null || name.trim().isEmpty()) {
            throw new IllegalArgumentException("Le nom du département est obligatoire !");
        }

        return new DepartementCreateDTO(code.trim(), name.trim(), description != null ? description.trim() : null);
    }

    private DepartementDTO buildUpdateDTO(HttpServletRequest req, Long id) {
        String code = req.getParameter("code");
        String name = req.getParameter("name");
        String description = req.getParameter("description");

        if (code == null || code.trim().isEmpty()) {
            throw new IllegalArgumentException("Le code du département est obligatoire !");
        }
        if (name == null || name.trim().isEmpty()) {
            throw new IllegalArgumentException("Le nom du département est obligatoire !");
        }

        return new DepartementDTO(id, code.trim(), name.trim(), description != null ? description.trim() : null);
    }
}
