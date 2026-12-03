<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map"%>
<%@ include file="/jsp/includes/escape.jspf" %>
<%
String ctx = request.getContextPath();
Map<String, Integer> stats = (Map<String, Integer>) request.getAttribute("stats");
String status = (String) request.getAttribute("status");
int totalDonors = (stats != null && stats.get("total_donors") != null) ? stats.get("total_donors") : 0;
int pendingRequests = (stats != null && stats.get("blood_request") != null) ? stats.get("blood_request") : 0;
int stockUnits = (stats != null && stats.get("stock_units") != null) ? stats.get("stock_units") : 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Admin Dashboard &mdash; <%=application.getInitParameter("appName")%></title>
  <link rel="stylesheet" href="<%=ctx%>/css/styles.css?v=2" />
</head>
<body class="admin-body">
  <div class="admin-layout">
    <%@ include file="navbar.jsp" %>

    <div class="admin-main">
      <header class="admin-topbar">
        <div class="topbar-left">
          <button type="button" class="sidebar-open-btn" id="sidebarOpenBtn" aria-label="Open navigation menu">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <line x1="3" y1="6" x2="21" y2="6"/>
              <line x1="3" y1="12" x2="21" y2="12"/>
              <line x1="3" y1="18" x2="21" y2="18"/>
            </svg>
          </button>
          <h1 class="topbar-title">Admin Dashboard</h1>
        </div>
        <div class="topbar-right">
          <span class="badge badge-success badge-dot">Admin Session Active</span>
        </div>
      </header>

      <main class="admin-content">
        <div class="page-header-row">
          <div>
            <h2>Blood Bank Overview</h2>
            <p>Live operational metrics across registered donors, pending hospital requests, and available units.</p>
          </div>
          <a href="<%=ctx%>/ManageBloodRequest" class="btn btn-primary btn-sm">Review Requests</a>
        </div>

        <% if (status != null && !status.isEmpty()) { %>
        <div class="alert alert-danger" role="alert">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <circle cx="12" cy="12" r="10"/>
            <line x1="12" y1="8" x2="12" y2="12"/>
            <line x1="12" y1="16" x2="12.01" y2="16"/>
          </svg>
          <div>
            <span class="alert-title">Dashboard Notice</span>
            <%=esc(status)%>
          </div>
        </div>
        <% } %>

        <!-- KPI Cards -->
        <section class="kpi-grid" aria-label="Key Metrics">
          <article class="kpi-card">
            <div class="kpi-top">
              <span class="kpi-label">Total Registered Donors</span>
              <span class="kpi-icon kpi-icon-red" aria-hidden="true">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                  <circle cx="9" cy="7" r="4"/>
                  <path d="M23 21v-2a4 4 0 0 0-3-3.87"/>
                  <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                </svg>
              </span>
            </div>
            <div class="kpi-value tabular-nums" id="donorCount"><%=totalDonors%></div>
            <div class="kpi-footer">
              <span>Active donor profiles</span>
              <a href="<%=ctx%>/ManageDonors" class="kpi-link">Manage Donors &rarr;</a>
            </div>
          </article>

          <article class="kpi-card">
            <div class="kpi-top">
              <span class="kpi-label">Pending Blood Requests</span>
              <span class="kpi-icon kpi-icon-amber" aria-hidden="true">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <circle cx="12" cy="12" r="10"/>
                  <polyline points="12 6 12 12 16 14"/>
                </svg>
              </span>
            </div>
            <div class="kpi-value tabular-nums" id="requestCount"><%=pendingRequests%></div>
            <div class="kpi-footer">
              <span>Awaiting triage</span>
              <a href="<%=ctx%>/ManageBloodRequest" class="kpi-link">Review Queue &rarr;</a>
            </div>
          </article>

          <article class="kpi-card">
            <div class="kpi-top">
              <span class="kpi-label">Available Blood Units</span>
              <span class="kpi-icon kpi-icon-emerald" aria-hidden="true">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/>
                </svg>
              </span>
            </div>
            <div class="kpi-value tabular-nums" id="bloodStock"><%=stockUnits%></div>
            <div class="kpi-footer">
              <span>Across all 8 blood groups</span>
              <a href="<%=ctx%>/ManageBloodStock" class="kpi-link">Inspect Stock &rarr;</a>
            </div>
          </article>
        </section>

        <!-- Quick Workflows -->
        <section>
          <h3 style="font-size: 1.05rem; margin-bottom: 14px;">Quick Operations</h3>
          <div class="quick-actions-grid">
            <a href="<%=ctx%>/ManageDonors" class="quick-action-card">
              <span class="kpi-icon kpi-icon-red" aria-hidden="true">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                  <circle cx="8.5" cy="7" r="4"/>
                  <line x1="20" y1="8" x2="20" y2="14"/>
                  <line x1="23" y1="11" x2="17" y2="11"/>
                </svg>
              </span>
              <div>
                <h3>Log Donor Units</h3>
                <p>Update donated blood units for registered donors to increment central blood stock.</p>
              </div>
            </a>

            <a href="<%=ctx%>/ManageBloodRequest" class="quick-action-card">
              <span class="kpi-icon kpi-icon-amber" aria-hidden="true">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <polyline points="9 11 12 14 22 4"/>
                  <path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/>
                </svg>
              </span>
              <div>
                <h3>Approve Hospital Requests</h3>
                <p>Review urgency levels and approve or reject incoming hospital blood requests.</p>
              </div>
            </a>

            <a href="<%=ctx%>/ManageBloodStock" class="quick-action-card">
              <span class="kpi-icon kpi-icon-blue" aria-hidden="true">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <line x1="18" y1="20" x2="18" y2="10"/>
                  <line x1="12" y1="20" x2="12" y2="4"/>
                  <line x1="6" y1="20" x2="6" y2="14"/>
                </svg>
              </span>
              <div>
                <h3>Audit Blood Stock</h3>
                <p>Check available, donated, and cumulative units across every ABO &amp; Rh blood group.</p>
              </div>
            </a>
          </div>
        </section>
      </main>

      <footer class="admin-footer">
        <span>&copy; 2026 <%=application.getInitParameter("appName")%> | BloodSync Admin Console</span>
        <span>Database Synchronized</span>
      </footer>
    </div>
  </div>

  <script src="<%=ctx%>/Javascript/admin.js"></script>
</body>
</html>
