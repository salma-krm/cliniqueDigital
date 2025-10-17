package org.cliniquedigitale.controller;

import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.cliniquedigitale.domaine.model.staff.StaffCreateDTO;
import org.cliniquedigitale.domaine.model.staff.StaffUpdateDTO;
import org.cliniquedigitale.domaine.model.staff.StaffDTO;
import org.cliniquedigitale.domaine.service.StaffService;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/staff", "/staff/create", "/staff/update", "/staff/delete"})
public class StaffServlet extends HttpServlet {

    @Inject
    private StaffService staffService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        switch (path) {
            case "/staff":
                showStaffList(req, resp);
                break;
            case "/staff/create":
                showCreateForm(req, resp);
                break;
            case "/staff/update":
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
            case "/staff/create":
                createStaff(req, resp);
                break;
            case "/staff/update":
                updateStaff(req, resp);
                break;
            case "/staff/delete":
                deleteStaff(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showStaffList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<StaffDTO> staffList = staffService.getAll();
        req.setAttribute("staffList", staffList);
        req.getRequestDispatcher("/WEB-INF/views/staff/list.jsp").forward(req, resp);
    }

    private void showCreateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/staff/create.jsp").forward(req, resp);
    }

    private void createStaff(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String firstName = req.getParameter("firstName");
            String lastName = req.getParameter("lastName");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String confirmPassword = req.getParameter("confirmPassword");
            String position = req.getParameter("position");

            if (firstName == null || firstName.isEmpty() ||
                    lastName == null || lastName.isEmpty() ||
                    email == null || email.isEmpty() ||
                    password == null || password.isEmpty() ||
                    position == null || position.isEmpty()) {
                req.setAttribute("error", "⚠️ Veuillez remplir tous les champs obligatoires.");
                req.getRequestDispatcher("/WEB-INF/views/staff/create.jsp").forward(req, resp);
                return;
            }

            if (!password.equals(confirmPassword)) {
                req.setAttribute("error", "⚠️ Les mots de passe ne correspondent pas !");
                req.getRequestDispatcher("/WEB-INF/views/staff/create.jsp").forward(req, resp);
                return;
            }

            StaffCreateDTO dto = new StaffCreateDTO();
            dto.setFirstName(firstName);
            dto.setLastName(lastName);
            dto.setEmail(email);
            dto.setPassword(password);
            dto.setPosition(position);

            staffService.create(dto);
            req.setAttribute("success", "✅ Le membre du personnel a été ajouté avec succès !");
        } catch (IllegalArgumentException e) {
            req.setAttribute("error", "⚠️ " + e.getMessage());
        } catch (Exception e) {
            req.setAttribute("error", "❌ Une erreur est survenue lors de la création du personnel : " + e.getMessage());
        }

        req.getRequestDispatcher("/WEB-INF/views/staff/create.jsp").forward(req, resp);
    }

    private void showUpdateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        StaffDTO staff = staffService.getById(id);
        req.setAttribute("staff", staff);
        req.getRequestDispatcher("/WEB-INF/views/staff/update.jsp").forward(req, resp);
    }

    private void updateStaff(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        StaffUpdateDTO dto = new StaffUpdateDTO();
        dto.setId(Long.parseLong(req.getParameter("id")));
        dto.setEmail(req.getParameter("email"));
        dto.setFirstName(req.getParameter("firstName"));
        dto.setLastName(req.getParameter("lastName"));
        dto.setPosition(req.getParameter("position"));
        dto.setIsActive(Boolean.parseBoolean(req.getParameter("isActive")));
        staffService.update(dto);
        resp.sendRedirect(req.getContextPath() + "/staff");
    }

    private void deleteStaff(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        staffService.delete(id);
        resp.sendRedirect(req.getContextPath() + "/staff");
    }
}
