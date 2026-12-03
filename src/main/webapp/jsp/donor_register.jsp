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
  <title>Donor Registration &mdash; <%=application.getInitParameter("appName")%></title>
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
          <span>Become a Donor</span>
        </div>
        <h1>Voluntary Blood Donor Registration</h1>
        <p>Join our life-saving donor network. Once registered, blood bank coordinators can reach out and record your donated units.</p>
      </div>
    </section>

    <section class="split-form-section">
      <div class="container split-layout">
        <!-- Left Eligibility Panel -->
        <aside class="info-panel">
          <h2>Before You Register</h2>
          <p>Please ensure you meet basic blood donation readiness guidelines so our medical team can schedule you smoothly.</p>

          <ul class="checklist">
            <li>
              <span class="checklist-icon" aria-hidden="true">
                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
              </span>
              <span><strong>Age &amp; Health:</strong> Generally 18&ndash;65 years old, feeling healthy and well-rested on donation day.</span>
            </li>
            <li>
              <span class="checklist-icon" aria-hidden="true">
                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
              </span>
              <span><strong>Unique Contact Number:</strong> Provide an active 10-digit mobile number so coordinators can contact you directly.</span>
            </li>
            <li>
              <span class="checklist-icon" aria-hidden="true">
                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
              </span>
              <span><strong>Accurate Blood Group:</strong> Select your confirmed ABO &amp; Rh blood type for rapid emergency matching.</span>
            </li>
          </ul>

          <div class="info-panel-image">
            <img src="<%=ctx%>/images/blood2.jpg" alt="Modern blood donation clinic" />
          </div>
        </aside>

        <!-- Right Registration Form -->
        <div class="form-card">
          <div class="form-card-header">
            <h2>Donor Information</h2>
            <p>All fields marked with <span style="color: var(--brand-primary); font-weight: 700;">*</span> are required.</p>
          </div>

          <% if ("success".equals(status)) { %>
          <div class="alert alert-success" role="status">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
              <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
              <polyline points="22 4 12 14.01 9 11.01"/>
            </svg>
            <div>
              <span class="alert-title">Registration Successful</span>
              Thank you for registering as a blood donor! Your profile has been added to our network.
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
              <span class="alert-title">Registration Failed</span>
              Unable to complete registration. Please check your details (or ensure this contact number is not already registered) and try again.
            </div>
          </div>
          <% } %>

          <form id="donorRegisterForm" action="<%=ctx%>/DonorServlet" method="post" onsubmit="return validateForm()" novalidate>
            <div class="form-grid">
              <div class="form-group full-width">
                <label class="form-label" for="name">Full Name <span class="req">*</span></label>
                <input type="text" class="form-control" id="name" name="name" maxlength="100" placeholder="e.g., Aarav Sharma"
                  value="<%= "failed".equals(status) ? esc(request.getParameter("name")) : "" %>" required />
                <span class="field-error" id="nameError">Please enter your full name.</span>
              </div>

              <div class="form-group">
                <label class="form-label" for="blood_type">Blood Type <span class="req">*</span></label>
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
                <label class="form-label" for="city">City <span class="req">*</span></label>
                <input type="text" class="form-control" id="city" name="city" maxlength="100" placeholder="e.g., Pune"
                  value="<%= "failed".equals(status) ? esc(request.getParameter("city")) : "" %>" required />
                <span class="field-error" id="cityError">Please enter your city.</span>
              </div>

              <div class="form-group full-width">
                <label class="form-label" for="contact">Contact Number <span class="req">*</span></label>
                <input type="tel" class="form-control tabular-nums" id="contact" name="contact" maxlength="10" inputmode="numeric" pattern="[0-9]{10}" placeholder="10-digit mobile number"
                  value="<%= "failed".equals(status) ? esc(request.getParameter("contact")) : "" %>" required />
                <span class="field-hint">Enter exactly 10 digits without spaces or country code.</span>
                <span class="field-error" id="contactError">Please enter a valid 10-digit contact number.</span>
              </div>
            </div>

            <div class="form-actions">
              <a href="<%=ctx%>/jsp/index.jsp" class="btn btn-ghost">Cancel</a>
              <button type="submit" class="btn btn-primary">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                  <path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/>
                  <polyline points="17 21 17 13 7 13 7 21"/>
                  <polyline points="7 3 7 8 15 8"/>
                </svg>
                Complete Registration
              </button>
            </div>
          </form>
        </div>
      </div>
    </section>
  </main>

  <script src="<%=ctx%>/Javascript/validation/donor_register.js"></script>
  <%@ include file="/jsp/footer.jsp" %>
</body>
</html>
