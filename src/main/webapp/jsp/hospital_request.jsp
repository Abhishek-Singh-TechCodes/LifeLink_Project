<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/jsp/includes/escape.jspf" %>
<%
String ctx = request.getContextPath();
String status = (String) request.getAttribute("status");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Request Blood &mdash; <%=application.getInitParameter("appName")%></title>
  <link rel="stylesheet" href="<%=ctx%>/css/styles.css?v=2" />
</head>
<body>
  <%@ include file="/jsp/public_header.jsp" %>

  <main class="main-content">
    <section class="page-intro">
      <div class="container">
        <div class="breadcrumb">
          <a href="<%=ctx%>/jsp/index.jsp">Home</a>
          <span>/</span>
          <span>Request Blood</span>
        </div>
        <h1>Hospital Blood Requisition</h1>
        <p>Submit an official blood unit request for your medical facility. Our administration desk prioritizes requests by clinical urgency.</p>
      </div>
    </section>

    <section class="split-form-section">
      <div class="container split-layout">
        <!-- Left Urgency Protocol Panel -->
        <aside class="info-panel">
          <h2>Urgency Classification Guide</h2>
          <p>Select the urgency tier that accurately reflects the patient&apos;s clinical timeline.</p>

          <div class="sla-list">
            <div class="sla-item">
              <div class="sla-item-top">
                <strong style="font-size: 0.9rem; color: var(--text-primary);">High Priority</strong>
                <span class="badge badge-danger badge-dot">High</span>
              </div>
              <p>Immediate trauma, acute hemorrhage, or emergency surgical intervention requiring urgent dispatch.</p>
            </div>

            <div class="sla-item">
              <div class="sla-item-top">
                <strong style="font-size: 0.9rem; color: var(--text-primary);">Medium Priority</strong>
                <span class="badge badge-warning badge-dot">Medium</span>
              </div>
              <p>Scheduled surgical procedures, inpatient transfusions, or planned clinical infusions within 24 hours.</p>
            </div>

            <div class="sla-item">
              <div class="sla-item-top">
                <strong style="font-size: 0.9rem; color: var(--text-primary);">Standard / Low</strong>
                <span class="badge badge-info badge-dot">Low</span>
              </div>
              <p>Routine blood bank replenishment or non-urgent scheduled transfusion support.</p>
            </div>
          </div>
        </aside>

        <!-- Right Request Form -->
        <div class="form-card">
          <div class="form-card-header">
            <h2>Requisition Details</h2>
            <p>Requests are queued as <strong>Pending</strong> until reviewed and approved against live stock.</p>
          </div>

          <% if ("success".equals(status)) { %>
          <div class="alert alert-success" role="status">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
              <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
              <polyline points="22 4 12 14.01 9 11.01"/>
            </svg>
            <div>
              <span class="alert-title">Request Submitted</span>
              Blood request submitted successfully. Our blood bank admin team will review it shortly.
            </div>
          </div>
          <% } else if ("failed".equals(status)) { %>
          <div class="alert alert-danger" role="alert">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
              <circle cx="12" cy="12" r="10"/>
              <line x1="12" y1="8" x2="12" y2="12"/>
              <line x1="12" y1="16" x2="12.01" y2="16"/>
            </svg>
            <div>
              <span class="alert-title">Submission Failed</span>
              Unable to submit your request. Please verify all fields and try again.
            </div>
          </div>
          <% } %>

          <form id="hospitalRequestForm" action="<%=ctx%>/HospitalRequestServlet" method="post" onsubmit="return validateForm()" novalidate>
            <div class="form-grid">
              <div class="form-group full-width">
                <label class="form-label" for="hospital_name">Hospital / Medical Center Name <span class="req">*</span></label>
                <input type="text" class="form-control" id="hospital_name" name="hospital_name" maxlength="150" placeholder="e.g., City Care General Hospital"
                  value="<%= "failed".equals(status) ? esc(request.getParameter("hospital_name")) : "" %>" required />
                <span class="field-error" id="hospitalNameError">Please enter the hospital name.</span>
              </div>

              <div class="form-group">
                <label class="form-label" for="blood_type">Required Blood Type <span class="req">*</span></label>
                <% String selType = "failed".equals(status) ? request.getParameter("blood_type") : ""; %>
                <select class="form-control" id="blood_type" name="blood_type" required>
                  <option value="A+" <%= "A+".equals(selType) ? "selected" : "" %>>A+ (A Positive)</option>
                  <option value="A-" <%= "A-".equals(selType) ? "selected" : "" %>>A- (A Negative)</option>
                  <option value="B+" <%= "B+".equals(selType) ? "selected" : "" %>>B+ (B Positive)</option>
                  <option value="B-" <%= "B-".equals(selType) ? "selected" : "" %>>B- (B Negative)</option>
                  <option value="O+" <%= "O+".equals(selType) ? "selected" : "" %>>O+ (O Positive)</option>
                  <option value="O-" <%= "O-".equals(selType) ? "selected" : "" %>>O- (O Negative)</option>
                  <option value="AB+" <%= "AB+".equals(selType) ? "selected" : "" %>>AB+ (AB Positive)</option>
                  <option value="AB-" <%= "AB-".equals(selType) ? "selected" : "" %>>AB- (AB Negative)</option>
                </select>
              </div>

              <div class="form-group">
                <label class="form-label" for="units">Requested Units <span class="req">*</span></label>
                <input type="number" class="form-control tabular-nums" id="units" name="requested_units" min="1" placeholder="e.g., 2"
                  value="<%= "failed".equals(status) ? esc(request.getParameter("requested_units")) : "1" %>" required />
                <span class="field-error" id="unitsError">Please enter at least 1 unit.</span>
              </div>

              <div class="form-group full-width">
                <label class="form-label" for="urgency">Urgency Level <span class="req">*</span></label>
                <% String selUrgency = "failed".equals(status) ? request.getParameter("urgency") : "Medium"; %>
                <select class="form-control" id="urgency" name="urgency" required>
                  <option value="Low" <%= "Low".equals(selUrgency) ? "selected" : "" %>>Low &mdash; Routine / Scheduled</option>
                  <option value="Medium" <%= "Medium".equals(selUrgency) ? "selected" : "" %>>Medium &mdash; Within 24 Hours</option>
                  <option value="High" <%= "High".equals(selUrgency) ? "selected" : "" %>>High &mdash; Critical Emergency</option>
                </select>
              </div>
            </div>

            <div class="form-actions">
              <a href="<%=ctx%>/jsp/index.jsp" class="btn btn-ghost">Cancel</a>
              <button type="submit" class="btn btn-primary">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                  <line x1="22" y1="2" x2="11" y2="13"/>
                  <polygon points="22 2 15 22 11 13 2 9 22 2"/>
                </svg>
                Submit Blood Request
              </button>
            </div>
          </form>
        </div>
      </div>
    </section>
  </main>

  <script src="<%=ctx%>/Javascript/validation/hospital_request.js"></script>
  <%@ include file="/jsp/footer.jsp" %>
</body>
</html>
