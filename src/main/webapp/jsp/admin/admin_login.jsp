<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String ctx = request.getContextPath();
String status = (String) request.getAttribute("status");
String appName = application.getInitParameter("appName");
if (appName == null || appName.isEmpty()) {
    appName = "LifeLink";
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Admin Login &mdash; <%=appName%></title>
  <link rel="stylesheet" href="<%=ctx%>/css/styles.css?v=2" />
</head>
<body>
  <div class="auth-page">
    <!-- Left Brand Showcase -->
    <aside class="auth-brand-pane">
      <a href="<%=ctx%>/jsp/index.jsp" class="brand-logo">
        <span class="brand-mark" aria-hidden="true">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/>
            <path d="M8 14h2l1.5-2.5L13 16l1.5-2H16"/>
          </svg>
        </span>
        <span>
          <%=appName%>
          <span class="brand-sub">BloodSync Administration</span>
        </span>
      </a>

      <div class="auth-hero-copy">
        <h1>Central Blood Bank Command Console</h1>
        <p>Monitor live blood unit inventory, verify donor contributions, and triage hospital blood requests with precision.</p>
        <ul class="auth-feature-list">
          <li>
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#fda4af" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
            Real-time dashboard metrics across donors, requests &amp; stock
          </li>
          <li>
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#fda4af" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
            Atomic stock reconciliation upon request approval
          </li>
          <li>
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#fda4af" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
            Protected administrative session controls
          </li>
        </ul>
      </div>

      <p style="font-size: 0.8125rem; color: #94a3b8;">&copy; 2026 <%=appName%> Blood Bank Management System</p>
    </aside>

    <!-- Right Sign-In Form -->
    <main class="auth-form-pane">
      <div class="auth-card">
        <div class="auth-card-header">
          <h2>Sign in to Admin Console</h2>
          <p>Enter your authorized coordinator credentials to continue.</p>
        </div>

        <% if ("failed".equals(status)) { %>
        <div class="alert alert-danger" role="alert">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <circle cx="12" cy="12" r="10"/>
            <line x1="12" y1="8" x2="12" y2="12"/>
            <line x1="12" y1="16" x2="12.01" y2="16"/>
          </svg>
          <div>
            <span class="alert-title">Authentication Failed</span>
            Invalid email or password. Please verify your credentials.
          </div>
        </div>
        <% } %>

        <form action="<%=ctx%>/AdminLoginServlet" method="post">
          <div class="form-group" style="margin-bottom: 16px;">
            <label class="form-label" for="email">Admin Email</label>
            <input type="email" class="form-control" id="email" name="email" placeholder="admin@gmail.com" autocomplete="username" required />
          </div>

          <div class="form-group" style="margin-bottom: 24px;">
            <label class="form-label" for="password">Password</label>
            <div class="password-wrap">
              <input type="password" class="form-control" id="password" name="password" placeholder="Enter password" autocomplete="current-password" required />
              <button type="button" class="password-toggle" id="togglePasswordBtn" aria-label="Toggle password visibility">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                  <circle cx="12" cy="12" r="3"/>
                </svg>
              </button>
            </div>
          </div>

          <button type="submit" class="btn btn-primary" style="width: 100%;">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
              <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>
              <polyline points="10 17 15 12 10 7"/>
              <line x1="15" y1="12" x2="3" y2="12"/>
            </svg>
            Sign In
          </button>
        </form>

        <a href="<%=ctx%>/jsp/index.jsp" class="auth-back-link">
          <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <line x1="19" y1="12" x2="5" y2="12"/>
            <polyline points="12 19 5 12 12 5"/>
          </svg>
          Back to Public Portal
        </a>
      </div>
    </main>
  </div>

  <script src="<%=ctx%>/Javascript/admin.js"></script>
</body>
</html>
