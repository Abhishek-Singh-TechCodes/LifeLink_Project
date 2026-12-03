<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String ctx = request.getContextPath();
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
  <title><%=appName%> &mdash; Blood Bank Management System</title>
  <link rel="stylesheet" href="<%=ctx%>/css/styles.css?v=2" />
</head>
<body>
  <%@ include file="/jsp/public_header.jsp" %>

  <main class="main-content">
    <!-- Hero Section -->
    <section class="hero-section">
      <div class="container hero-grid">
        <div>
          <span class="hero-eyebrow">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
              <path d="M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z"/>
            </svg>
            24/7 Emergency Blood Coordination
          </span>
          <h1 class="hero-title">
            Every Drop Connects a <span>Second Chance</span> at Life.
          </h1>
          <p class="hero-subtitle">
            <%=appName%> bridges voluntary blood donors, hospital care teams, and real-time blood bank inventory so critical units reach patients when every second matters.
          </p>

          <div class="hero-cta-group">
            <a href="<%=ctx%>/jsp/donor_register.jsp" class="btn btn-primary btn-lg">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                <path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                <circle cx="8.5" cy="7" r="4"/>
                <line x1="20" y1="8" x2="20" y2="14"/>
                <line x1="23" y1="11" x2="17" y2="11"/>
              </svg>
              Become a Donor
            </a>
            <a href="<%=ctx%>/jsp/hospital_request.jsp" class="btn btn-secondary btn-lg">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                <path d="M22 12h-4l-3 9L9 3l-3 9H2"/>
              </svg>
              Request Blood
            </a>
          </div>

          <div class="hero-trust-strip">
            <div class="trust-item">
              <strong>8 Groups</strong>
              <span>A, B, AB &amp; O (+/-) tracked</span>
            </div>
            <div class="trust-item">
              <strong>1 Donation</strong>
              <span>Can help save up to 3 lives</span>
            </div>
            <div class="trust-item">
              <strong>Real-Time</strong>
              <span>Verified stock dispatch</span>
            </div>
          </div>
        </div>

        <div class="hero-visual-card">
          <img src="<%=ctx%>/images/blood3.jpg" alt="Blood groups A, B, O, and AB connecting to save lives" />
          <div class="hero-floating-card">
            <div>
              <div class="fc-title">Hospital &amp; Donor Sync</div>
              <div class="fc-desc">Automated inventory tracking on approval</div>
            </div>
            <span class="badge badge-success badge-dot">Active Network</span>
          </div>
        </div>
      </div>
    </section>

    <!-- How It Works -->
    <section class="section">
      <div class="container">
        <div class="section-header">
          <span class="section-kicker">How <%=appName%> Works</span>
          <h2>Seamless Coordination from Donor to Bedside</h2>
          <p>A streamlined, accountable three-step workflow ensures blood units are safely logged, tracked, and dispatched to hospitals.</p>
        </div>

        <div class="grid-3">
          <article class="feature-card">
            <div class="icon-box">
              <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                <circle cx="8.5" cy="7" r="4"/>
                <polyline points="17 11 19 13 23 9"/>
              </svg>
            </div>
            <h3>1. Register as a Donor</h3>
            <p>Submit your name, blood group, city, and 10-digit contact details in under a minute to join the active donor registry.</p>
          </article>

          <article class="feature-card">
            <div class="icon-box">
              <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/>
              </svg>
            </div>
            <h3>2. Stock Verification</h3>
            <p>Blood bank coordinators record donated units directly into the central stock ledger across all eight ABO/Rh blood types.</p>
          </article>

          <article class="feature-card">
            <div class="icon-box">
              <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <rect x="3" y="3" width="18" height="18" rx="2"/>
                <path d="M12 8v8"/>
                <path d="M8 12h8"/>
              </svg>
            </div>
            <h3>3. Hospital Dispatch</h3>
            <p>Hospitals submit prioritized requests (Low, Medium, or High urgency). Approved requests automatically reconcile live stock.</p>
          </article>
        </div>
      </div>
    </section>

    <!-- Blood Compatibility Reference -->
    <section class="section section-alt">
      <div class="container">
        <div class="section-header">
          <span class="section-kicker">Compatibility Guide</span>
          <h2>All Eight Blood Groups Supported</h2>
          <p>Every blood type plays a vital role in emergency trauma, surgery, oncology, and maternity care.</p>
        </div>

        <div class="grid-4">
          <div class="blood-type-card">
            <div class="bt-top">
              <span class="bt-label">O&minus;</span>
              <span class="bt-tag">Universal Donor</span>
            </div>
            <div class="bt-meta"><strong>Donate to:</strong> All blood types</div>
            <div class="bt-meta"><strong>Receive from:</strong> O&minus;</div>
          </div>

          <div class="blood-type-card">
            <div class="bt-top">
              <span class="bt-label">O+</span>
              <span class="bt-tag">High Demand</span>
            </div>
            <div class="bt-meta"><strong>Donate to:</strong> O+, A+, B+, AB+</div>
            <div class="bt-meta"><strong>Receive from:</strong> O+, O&minus;</div>
          </div>

          <div class="blood-type-card">
            <div class="bt-top">
              <span class="bt-label">A+</span>
              <span class="bt-tag">Common</span>
            </div>
            <div class="bt-meta"><strong>Donate to:</strong> A+, AB+</div>
            <div class="bt-meta"><strong>Receive from:</strong> A+, A&minus;, O+, O&minus;</div>
          </div>

          <div class="blood-type-card">
            <div class="bt-top">
              <span class="bt-label">A&minus;</span>
              <span class="bt-tag">Critical</span>
            </div>
            <div class="bt-meta"><strong>Donate to:</strong> A+, A&minus;, AB+, AB&minus;</div>
            <div class="bt-meta"><strong>Receive from:</strong> A&minus;, O&minus;</div>
          </div>

          <div class="blood-type-card">
            <div class="bt-top">
              <span class="bt-label">B+</span>
              <span class="bt-tag">Essential</span>
            </div>
            <div class="bt-meta"><strong>Donate to:</strong> B+, AB+</div>
            <div class="bt-meta"><strong>Receive from:</strong> B+, B&minus;, O+, O&minus;</div>
          </div>

          <div class="blood-type-card">
            <div class="bt-top">
              <span class="bt-label">B&minus;</span>
              <span class="bt-tag">Rare</span>
            </div>
            <div class="bt-meta"><strong>Donate to:</strong> B+, B&minus;, AB+, AB&minus;</div>
            <div class="bt-meta"><strong>Receive from:</strong> B&minus;, O&minus;</div>
          </div>

          <div class="blood-type-card">
            <div class="bt-top">
              <span class="bt-label">AB+</span>
              <span class="bt-tag">Universal Recipient</span>
            </div>
            <div class="bt-meta"><strong>Donate to:</strong> AB+</div>
            <div class="bt-meta"><strong>Receive from:</strong> All blood types</div>
          </div>

          <div class="blood-type-card">
            <div class="bt-top">
              <span class="bt-label">AB&minus;</span>
              <span class="bt-tag">Rarest</span>
            </div>
            <div class="bt-meta"><strong>Donate to:</strong> AB+, AB&minus;</div>
            <div class="bt-meta"><strong>Receive from:</strong> AB&minus;, A&minus;, B&minus;, O&minus;</div>
          </div>
        </div>
      </div>
    </section>

    <!-- Bottom CTA Banner -->
    <section class="section">
      <div class="container">
        <div class="cta-banner">
          <div>
            <h2>Ready to Make an Immediate Impact?</h2>
            <p>Every two seconds, someone needs blood. Register as a donor today or submit a verified hospital blood request.</p>
          </div>
          <div class="cta-banner-actions">
            <a href="<%=ctx%>/jsp/donor_register.jsp" class="btn btn-primary btn-lg">Register as Donor</a>
            <a href="<%=ctx%>/jsp/hospital_request.jsp" class="btn btn-secondary btn-lg">Hospital Request</a>
          </div>
        </div>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/footer.jsp" %>
</body>
</html>
