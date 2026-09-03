<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="role" value="${sessionScope.role}" />
<c:choose>
    <c:when test="${role == 'ADMIN'}"><c:set var="home" value="${ctx}/admin"/></c:when>
    <c:when test="${role == 'STAFF'}"><c:set var="home" value="${ctx}/staff"/></c:when>
    <c:when test="${role == 'DOCTOR'}"><c:set var="home" value="${ctx}/availability"/></c:when>
    <c:when test="${role == 'PATIENT'}"><c:set var="home" value="${ctx}/patient/dashboard"/></c:when>
    <c:otherwise><c:set var="home" value="${ctx}/login"/></c:otherwise>
</c:choose>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Access Denied — KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        *{margin:0;padding:0;box-sizing:border-box}
        body{font-family:'Inter',sans-serif;background:linear-gradient(160deg,#f6f8fc,#eff4ff);
            color:#0f1e34;min-height:100vh;display:flex;align-items:center;justify-content:center;padding:24px}
        .card{background:#fff;border:1px solid #e8edf5;border-radius:24px;padding:56px 48px;max-width:520px;width:100%;
            text-align:center;box-shadow:0 40px 90px -40px rgba(15,30,52,.4)}
        .lock{width:88px;height:88px;margin:0 auto 26px;border-radius:24px;display:flex;align-items:center;justify-content:center;
            background:linear-gradient(135deg,#fee2e2,#fef2f2);color:#dc2626}
        .lock svg{width:42px;height:42px;stroke-width:1.8}
        .code{font-family:'Lora',serif;font-size:2.9rem;font-weight:700;letter-spacing:-1px;
            background:linear-gradient(135deg,#2563EB,#10B981);-webkit-background-clip:text;background-clip:text;-webkit-text-fill-color:transparent}
        h1{font-family:'Lora',serif;font-size:1.5rem;margin:4px 0 12px;color:#0f1e34}
        p{color:#64748b;font-size:1rem;line-height:1.6;margin-bottom:8px}
        .path{display:inline-block;margin:6px 0 24px;font-family:monospace;font-size:.85rem;color:#475569;
            background:#f6f8fc;border:1px solid #e8edf5;border-radius:8px;padding:6px 12px}
        .actions{display:flex;gap:12px;justify-content:center;flex-wrap:wrap;margin-top:8px}
        .btn{display:inline-flex;align-items:center;gap:8px;padding:13px 24px;border-radius:12px;font-weight:600;
            font-size:.95rem;text-decoration:none;transition:all .2s;border:1.5px solid transparent}
        .btn svg{width:18px;height:18px}
        .btn-primary{background:#2563EB;color:#fff;box-shadow:0 12px 26px -12px rgba(37,99,235,.8)}
        .btn-primary:hover{background:#1d4ed8;transform:translateY(-2px)}
        .btn-ghost{background:#fff;color:#475569;border-color:#e8edf5}
        .btn-ghost:hover{border-color:#2563EB;color:#2563EB}
    </style>
</head>
<body>
    <div class="card">
        <div class="lock">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round">
                <rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/><circle cx="12" cy="16" r="1"/>
            </svg>
        </div>
        <div class="code">403</div>
        <h1>Access Denied</h1>
        <p>You don't have permission to access this page with your current role
            <c:if test="${not empty role}">(<strong>${role}</strong>)</c:if>.</p>
        <c:if test="${not empty deniedPath}"><span class="path">${deniedPath}</span></c:if>
        <div class="actions">
            <a href="${home}" class="btn btn-primary">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><path d="M9 22V12h6v10"/></svg>
                Go to my dashboard
            </a>
            <a href="${ctx}/logout" class="btn btn-ghost">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="m16 17 5-5-5-5M21 12H9"/></svg>
                Sign out
            </a>
        </div>
    </div>
</body>
</html>
