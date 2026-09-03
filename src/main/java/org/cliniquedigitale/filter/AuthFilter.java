package org.cliniquedigitale.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.cliniquedigitale.enumeration.Role;

import java.io.IOException;
import java.util.EnumSet;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/**
 * Central Role-Based Access Control filter.
 * <p>
 * Runs on every request. Public paths pass through; every other path requires an
 * authenticated session, and access is granted only if the session role is allowed
 * for the matched route (longest-prefix wins). Unauthenticated users are redirected
 * to /login; authenticated-but-forbidden users get a 403 page.
 */
@WebFilter("/*")
public class AuthFilter implements Filter {

    /** Paths reachable without authentication. */
    private static final Set<String> PUBLIC_EXACT = Set.of(
            "", "/", "/index.jsp", "/login", "/logout", "/register-patient", "/access-denied"
    );

    /** Route -> allowed roles. Longest matching prefix wins. */
    private static final Map<String, Set<Role>> RULES = new LinkedHashMap<>();
    static {
        RULES.put("/admin",                EnumSet.of(Role.ADMIN));
        RULES.put("/dashboard",            EnumSet.of(Role.ADMIN));
        RULES.put("/patient/dashboard",    EnumSet.of(Role.PATIENT));
        RULES.put("/patient",              EnumSet.of(Role.ADMIN, Role.STAFF));
        RULES.put("/doctor",               EnumSet.of(Role.ADMIN));
        RULES.put("/staff",                EnumSet.of(Role.ADMIN));
        RULES.put("/speciality",           EnumSet.of(Role.ADMIN));
        RULES.put("/department",           EnumSet.of(Role.ADMIN));
        RULES.put("/availability/search",  EnumSet.of(Role.PATIENT, Role.ADMIN, Role.STAFF));
        RULES.put("/availability",         EnumSet.of(Role.DOCTOR)); // doctor-scoped: "my availabilities"
        RULES.put("/medical-note",         EnumSet.of(Role.DOCTOR)); // doctor-scoped: clinical notes
        RULES.put("/mes-appointments",     EnumSet.of(Role.PATIENT));
        RULES.put("/appointment/create",   EnumSet.of(Role.PATIENT, Role.ADMIN, Role.STAFF));
        RULES.put("/appointment/cancel",   EnumSet.of(Role.PATIENT, Role.ADMIN, Role.STAFF));
        RULES.put("/appointment",          EnumSet.of(Role.ADMIN, Role.STAFF, Role.DOCTOR));
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String path = req.getServletPath();
        if (path == null) path = "/";

        // 1) Public paths & static assets bypass RBAC
        if (isPublic(path)) {
            chain.doFilter(request, response);
            return;
        }

        // 2) Require authentication
        HttpSession session = req.getSession(false);
        Object user = (session != null) ? session.getAttribute("user") : null;
        Object roleObj = (session != null) ? session.getAttribute("role") : null;

        if (user == null || roleObj == null) {
            if (session != null) {
                session.setAttribute("error", "Veuillez vous connecter pour continuer.");
            }
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Role role;
        try {
            role = (roleObj instanceof Role) ? (Role) roleObj : Role.valueOf(roleObj.toString());
        } catch (IllegalArgumentException e) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // 3) Authorize by role
        Set<Role> allowed = matchRule(path);
        if (allowed != null && !allowed.contains(role)) {
            resp.setStatus(HttpServletResponse.SC_FORBIDDEN);
            req.setAttribute("deniedPath", path);
            req.getRequestDispatcher("/WEB-INF/views/403.jsp").forward(req, resp);
            return;
        }

        chain.doFilter(request, response);
    }

    private boolean isPublic(String path) {
        if (PUBLIC_EXACT.contains(path)) return true;
        if (path.startsWith("/assets/")) return true;
        return path.matches(".*\\.(css|js|png|jpe?g|gif|svg|ico|woff2?|ttf|map)$");
    }

    /** Returns allowed roles for the longest route prefix matching the path, or null if unruled. */
    private Set<Role> matchRule(String path) {
        String bestKey = null;
        for (String key : RULES.keySet()) {
            if (path.equals(key) || path.startsWith(key + "/")) {
                if (bestKey == null || key.length() > bestKey.length()) {
                    bestKey = key;
                }
            }
        }
        return (bestKey == null) ? null : RULES.get(bestKey);
    }
}
