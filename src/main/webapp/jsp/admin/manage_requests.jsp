<%@ page import="java.util.List"%>
<%@ page import="in.lifelink.pojo.BloodRequestPojo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/jsp/includes/escape.jspf" %>
<%
String ctx = request.getContextPath();
List<BloodRequestPojo> bloodRequests = (List<BloodRequestPojo>) request.getAttribute("bloodReqList");
String status = (String) request.getAttribute("status");
boolean isPost = "POST".equalsIgnoreCase(request.getMethod());
String submittedId = request.getParameter("id");
String submittedTargetStatus = request.getParameter("status");
boolean postLikelyBlockedByStock = false;
if (isPost && submittedId != null && "Approved".equalsIgnoreCase(submittedTargetStatus) && bloodRequests != null) {
    for (BloodRequestPojo r : bloodRequests) {
        if (String.valueOf(r.getRequestId()).equals(submittedId) && "Pending".equalsIgnoreCase(r.getStatus())) {
            postLikelyBlockedByStock = true;
            break;
        }
    }
}
int totalReqs = (bloodRequests != null) ? bloodRequests.size() : 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Manage Blood Requests &mdash; <%=application.getInitParameter("appName")%></title>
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
          <h1 class="topbar-title">Blood Requests</h1>
        </div>
        <div class="topbar-right">
          <span class="badge badge-neutral tabular-nums"><%=totalReqs%> Total Requests</span>
        </div>
      </header>

      <main class="admin-content">
        <div class="page-header-row">
          <div>
            <h2>Hospital Blood Requisitions</h2>
            <p>Approve requests to automatically deduct units from Blood Stock, or reject unavailable requisitions.</p>
          </div>
          <a href="<%=ctx%>/ManageBloodStock" class="btn btn-secondary btn-sm">Check Available Stock</a>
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
            Unable to load or update blood requests. Please try again.
          </div>
        </div>
        <% } else if (postLikelyBlockedByStock) { %>
        <div class="alert alert-danger" role="alert">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <circle cx="12" cy="12" r="10"/>
            <line x1="12" y1="8" x2="12" y2="12"/>
            <line x1="12" y1="16" x2="12.01" y2="16"/>
          </svg>
          <div>
            <span class="alert-title">Approval Could Not Be Completed</span>
            Request #<%=esc(submittedId)%> remains Pending &mdash; available stock units for that blood type may be insufficient.
          </div>
        </div>
        <% } else if (isPost && "success".equals(status)) { %>
        <div class="alert alert-success" role="status">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
            <polyline points="22 4 12 14.01 9 11.01"/>
          </svg>
          <div>
            <span class="alert-title">Request Updated</span>
            Request status updated successfully.
          </div>
        </div>
        <% } %>

        <div class="panel">
          <div class="panel-header">
            <div class="filter-tabs" role="tablist" aria-label="Filter requests by status">
              <button type="button" class="filter-tab active" data-status-filter="">All</button>
              <button type="button" class="filter-tab" data-status-filter="pending">Pending</button>
              <button type="button" class="filter-tab" data-status-filter="approved">Approved</button>
              <button type="button" class="filter-tab" data-status-filter="rejected">Rejected</button>
            </div>

            <div class="toolbar">
              <div class="search-input-wrap">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                  <circle cx="11" cy="11" r="8"/>
                  <line x1="21" y1="21" x2="16.65" y2="16.65"/>
                </svg>
                <input type="text" id="requestSearchInput" class="search-input" placeholder="Search hospital or blood type..." aria-label="Search blood requests" />
              </div>
              <select id="urgencyFilter" class="filter-select" aria-label="Filter by urgency">
                <option value="">All Urgencies</option>
                <option value="high">High</option>
                <option value="medium">Medium</option>
                <option value="low">Low</option>
              </select>
            </div>
          </div>

          <div class="table-responsive">
            <table class="data-table" id="requestsTable">
              <thead>
                <tr>
                  <th>Request ID</th>
                  <th>Hospital</th>
                  <th>Blood Type</th>
                  <th>Units</th>
                  <th>Urgency</th>
                  <th>Status</th>
                  <th>Request Date</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                <%
                if (bloodRequests != null && !bloodRequests.isEmpty()) {
                  for (BloodRequestPojo requestPojo : bloodRequests) {
                    String reqUrgency = requestPojo.getUrgency() != null ? requestPojo.getUrgency() : "";
                    String reqStatus = requestPojo.getStatus() != null ? requestPojo.getStatus() : "";
                    String urgencyBadge = "badge-info";
                    if ("High".equalsIgnoreCase(reqUrgency)) urgencyBadge = "badge-danger";
                    else if ("Medium".equalsIgnoreCase(reqUrgency)) urgencyBadge = "badge-warning";

                    String statusBadge = "badge-warning";
                    if ("Approved".equalsIgnoreCase(reqStatus)) statusBadge = "badge-success";
                    else if ("Rejected".equalsIgnoreCase(reqStatus)) statusBadge = "badge-danger";
                %>
                <tr data-status="<%=esc(reqStatus.toLowerCase())%>" data-urgency="<%=esc(reqUrgency.toLowerCase())%>" data-search="<%=esc((requestPojo.getHospitalName() + " " + requestPojo.getBloodType()).toLowerCase())%>">
                  <td class="tabular-nums">#<%=requestPojo.getRequestId()%></td>
                  <td class="cell-primary"><%=esc(requestPojo.getHospitalName())%></td>
                  <td><span class="blood-pill"><%=esc(requestPojo.getBloodType())%></span></td>
                  <td class="tabular-nums"><strong><%=requestPojo.getRequestedUnits()%></strong> units</td>
                  <td><span class="badge <%=urgencyBadge%> badge-dot"><%=esc(reqUrgency)%></span></td>
                  <td><span class="badge <%=statusBadge%>"><%=esc(reqStatus)%></span></td>
                  <td class="tabular-nums"><%=requestPojo.getRequestDate() != null ? esc(requestPojo.getRequestDate()) : "&mdash;"%></td>
                  <td>
                    <% if ("Pending".equalsIgnoreCase(reqStatus)) { %>
                    <div class="action-group">
                      <form action="<%=ctx%>/ManageBloodRequest" method="post" style="display:inline;">
                        <input type="hidden" name="id" value="<%=requestPojo.getRequestId()%>" />
                        <input type="hidden" name="status" value="Approved" />
                        <button type="submit" class="btn btn-success btn-sm">Approve</button>
                      </form>
                      <form action="<%=ctx%>/ManageBloodRequest" method="post" style="display:inline;">
                        <input type="hidden" name="id" value="<%=requestPojo.getRequestId()%>" />
                        <input type="hidden" name="status" value="Rejected" />
                        <button type="submit" class="btn btn-danger-outline btn-sm">Reject</button>
                      </form>
                    </div>
                    <% } else { %>
                    <span class="badge badge-neutral">Processed (<%=esc(reqStatus)%>)</span>
                    <% } %>
                  </td>
                </tr>
                <%
                  }
                } else {
                %>
                <tr>
                  <td colspan="8">
                    <div class="empty-state">
                      <strong>No blood requests found</strong>
                      Incoming hospital requisitions will appear here for review.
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
        <span>&copy; 2026 <%=application.getInitParameter("appName")%> | Blood Requests</span>
        <span>Approvals verify and deduct live inventory automatically</span>
      </footer>
    </div>
  </div>

  <script src="<%=ctx%>/Javascript/admin.js"></script>
</body>
</html>
