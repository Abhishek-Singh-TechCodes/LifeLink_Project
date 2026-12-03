<%@ page import="java.util.List"%>
<%@ page import="in.lifelink.pojo.BloodDonorPojo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/jsp/includes/escape.jspf" %>
<%
String ctx = request.getContextPath();
List<BloodDonorPojo> donors = (List<BloodDonorPojo>) request.getAttribute("donorList");
String status = (String) request.getAttribute("status");
boolean isPost = "POST".equalsIgnoreCase(request.getMethod());
int donorCount = (donors != null) ? donors.size() : 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Manage Donors &mdash; <%=application.getInitParameter("appName")%></title>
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
          <h1 class="topbar-title">Manage Donors</h1>
        </div>
        <div class="topbar-right">
          <span class="badge badge-neutral tabular-nums"><%=donorCount%> Registered</span>
        </div>
      </header>

      <main class="admin-content">
        <div class="page-header-row">
          <div>
            <h2>Registered Donor Directory</h2>
            <p>Update donated unit counts (automatically credited to central blood stock) or remove donor records.</p>
          </div>
          <a href="<%=ctx%>/jsp/donor_register.jsp" class="btn btn-secondary btn-sm">+ Add Donor (Public Form)</a>
        </div>

        <% if ("failed".equals(status)) { %>
        <div class="alert alert-danger" role="alert">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <circle cx="12" cy="12" r="10"/>
            <line x1="12" y1="8" x2="12" y2="12"/>
            <line x1="12" y1="16" x2="12.01" y2="16"/>
          </svg>
          <div>
            <span class="alert-title">Operation Failed</span>
            Unable to complete the donor operation. Please try again.
          </div>
        </div>
        <% } else if (isPost && "success".equals(status)) { %>
        <div class="alert alert-success" role="status">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
            <polyline points="22 4 12 14.01 9 11.01"/>
          </svg>
          <div>
            <span class="alert-title">Donor Updated</span>
            Operation completed successfully and synchronized with database.
          </div>
        </div>
        <% } %>

        <div class="panel">
          <div class="panel-header">
            <div class="panel-title">Donor List</div>
            <div class="toolbar">
              <div class="search-input-wrap">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                  <circle cx="11" cy="11" r="8"/>
                  <line x1="21" y1="21" x2="16.65" y2="16.65"/>
                </svg>
                <input type="text" id="donorSearchInput" class="search-input" placeholder="Search name, city, or contact..." aria-label="Search donors" />
              </div>
              <select id="donorBloodFilter" class="filter-select" aria-label="Filter by blood type">
                <option value="">All Blood Types</option>
                <option value="A+">A+</option>
                <option value="A-">A-</option>
                <option value="B+">B+</option>
                <option value="B-">B-</option>
                <option value="O+">O+</option>
                <option value="O-">O-</option>
                <option value="AB+">AB+</option>
                <option value="AB-">AB-</option>
              </select>
            </div>
          </div>

          <div class="table-responsive">
            <table class="data-table" id="donorsTable">
              <thead>
                <tr>
                  <th>ID</th>
                  <th>Donor</th>
                  <th>Blood Type</th>
                  <th>City</th>
                  <th>Contact</th>
                  <th>Blood Units</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                <%
                if (donors != null && !donors.isEmpty()) {
                  for (BloodDonorPojo donor : donors) {
                    String donorName = donor.getName() != null ? donor.getName().trim() : "";
                    String initial = donorName.isEmpty() ? "D" : donorName.substring(0, 1).toUpperCase();
                %>
                <tr data-blood="<%=esc(donor.getBloodType())%>" data-search="<%=esc((donor.getName() + " " + donor.getCity() + " " + donor.getContact()).toLowerCase())%>">
                  <td class="tabular-nums">#<%=donor.getDonorId()%></td>
                  <td>
                    <div class="cell-user">
                      <span class="avatar-circle" aria-hidden="true"><%=esc(initial)%></span>
                      <span class="cell-primary"><%=esc(donor.getName())%></span>
                    </div>
                  </td>
                  <td><span class="blood-pill"><%=esc(donor.getBloodType())%></span></td>
                  <td><%=esc(donor.getCity())%></td>
                  <td class="tabular-nums"><%=esc(donor.getContact())%></td>
                  <td>
                    <form action="<%=ctx%>/ManageDonors" method="post" class="inline-unit-form">
                      <input type="hidden" name="action" value="update" />
                      <input type="hidden" name="id" value="<%=donor.getDonorId()%>" />
                      <input type="number" name="unit" class="unit-input" value="<%=donor.getBloodUnit()%>" min="0" required aria-label="Blood units for <%=esc(donor.getName())%>" />
                      <button type="submit" class="btn btn-secondary btn-sm">Update</button>
                    </form>
                  </td>
                  <td>
                    <form action="<%=ctx%>/ManageDonors" method="post" class="confirm-delete-form" data-donor-name="<%=esc(donor.getName())%>">
                      <input type="hidden" name="action" value="delete" />
                      <input type="hidden" name="id" value="<%=donor.getDonorId()%>" />
                      <button type="submit" class="btn btn-danger-outline btn-sm">Delete</button>
                    </form>
                  </td>
                </tr>
                <%
                  }
                } else {
                %>
                <tr>
                  <td colspan="7">
                    <div class="empty-state">
                      <strong>No donors found</strong>
                      Registered donors will appear here once submitted via the public registration form.
                    </div>
                  </td>
                </tr>
                <%
                }
                %>
              </tbody>
            </table>
          </div>
        </div>
      </main>

      <footer class="admin-footer">
        <span>&copy; 2026 <%=application.getInitParameter("appName")%> | Manage Donors</span>
        <span>Tip: Updating units adds donated inventory to Blood Stock</span>
      </footer>
    </div>
  </div>

  <!-- Custom Delete Confirmation Modal -->
  <div class="modal-overlay" id="confirmModal" role="dialog" aria-modal="true" aria-labelledby="confirmModalTitle">
    <div class="modal-box">
      <h3 id="confirmModalTitle">Remove Donor Record?</h3>
      <p id="confirmModalMessage">Are you sure you want to delete this donor? This action cannot be undone.</p>
      <div class="modal-actions">
        <button type="button" class="btn btn-ghost btn-sm" id="confirmCancelBtn">Cancel</button>
        <button type="button" class="btn btn-primary btn-sm" id="confirmProceedBtn">Delete Donor</button>
      </div>
    </div>
  </div>

  <script src="<%=ctx%>/Javascript/admin.js"></script>
</body>
</html>
