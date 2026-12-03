<%
String adminNavUri = request.getRequestURI();
String adminNavCtx = request.getContextPath();
String adminNavApp = application.getInitParameter("appName");
if (adminNavApp == null || adminNavApp.isEmpty()) {
    adminNavApp = "LifeLink";
}
boolean isDash = adminNavUri.contains("admin_dashboard") || adminNavUri.contains("AdminDashboard");
boolean isDonors = adminNavUri.contains("manage_donors") || adminNavUri.contains("ManageDonors");
boolean isRequests = adminNavUri.contains("manage_requests") || adminNavUri.contains("ManageBloodRequest");
boolean isStock = adminNavUri.contains("blood_stock") || adminNavUri.contains("ManageBloodStock");
%>
<div class="sidebar-backdrop" id="sidebarBackdrop"></div>
<aside class="admin-sidebar" id="adminSidebar" aria-label="Admin Navigation">
  <div class="sidebar-header">
    <a href="<%=adminNavCtx%>/AdminDashboard" class="brand-logo">
      <span class="brand-mark" aria-hidden="true">
        <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
          <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/>
          <path d="M8 14h2l1.5-2.5L13 16l1.5-2H16"/>
        </svg>
      </span>
      <span>
        <%=adminNavApp%>
        <span class="brand-sub">Admin Console</span>
      </span>
    </a>
    <button type="button" class="sidebar-close-btn" id="sidebarCloseBtn" aria-label="Close navigation menu">
      <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
        <line x1="18" y1="6" x2="6" y2="18"/>
        <line x1="6" y1="6" x2="18" y2="18"/>
      </svg>
    </button>
  </div>

  <nav class="sidebar-nav">
    <div class="sidebar-section-label">Operations</div>

    <a href="<%=adminNavCtx%>/AdminDashboard" class="sidebar-link <%= isDash ? "active" : "" %>">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <rect x="3" y="3" width="7" height="7" rx="1"/>
        <rect x="14" y="3" width="7" height="7" rx="1"/>
        <rect x="14" y="14" width="7" height="7" rx="1"/>
        <rect x="3" y="14" width="7" height="7" rx="1"/>
      </svg>
      <span>Dashboard</span>
    </a>

    <a href="<%=adminNavCtx%>/ManageDonors" class="sidebar-link <%= isDonors ? "active" : "" %>">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
        <circle cx="9" cy="7" r="4"/>
        <path d="M23 21v-2a4 4 0 0 0-3-3.87"/>
        <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
      </svg>
      <span>Manage Donors</span>
    </a>

    <a href="<%=adminNavCtx%>/ManageBloodRequest" class="sidebar-link <%= isRequests ? "active" : "" %>">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
        <polyline points="14 2 14 8 20 8"/>
        <line x1="16" y1="13" x2="8" y2="13"/>
        <line x1="16" y1="17" x2="8" y2="17"/>
      </svg>
      <span>Blood Requests</span>
    </a>

    <a href="<%=adminNavCtx%>/ManageBloodStock" class="sidebar-link <%= isStock ? "active" : "" %>">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/>
      </svg>
      <span>Blood Stock</span>
    </a>

    <div class="sidebar-section-label" style="margin-top: 12px;">Portal</div>

    <a href="<%=adminNavCtx%>/jsp/index.jsp" class="sidebar-link">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"/>
        <polyline points="15 3 21 3 21 9"/>
        <line x1="10" y1="14" x2="21" y2="3"/>
      </svg>
      <span>Public Website</span>
    </a>
  </nav>

  <div class="sidebar-footer">
    <a href="<%=adminNavCtx%>/LogoutServlet" class="sidebar-link sidebar-link-danger">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
        <polyline points="16 17 21 12 16 7"/>
        <line x1="21" y1="12" x2="9" y2="12"/>
      </svg>
      <span>Sign Out</span>
    </a>
  </div>
</aside>
