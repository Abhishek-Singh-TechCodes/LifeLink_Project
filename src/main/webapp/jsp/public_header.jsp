<%
String navUri = request.getRequestURI();
String navCtx = request.getContextPath();
String navAppName = application.getInitParameter("appName");
if (navAppName == null || navAppName.isEmpty()) {
    navAppName = "LifeLink";
}
boolean navIsHome = navUri.endsWith("/index.jsp") || navUri.equals(navCtx + "/") || navUri.equals(navCtx);
boolean navIsDonor = navUri.contains("donor_register") || navUri.contains("DonorServlet");
boolean navIsRequest = navUri.contains("hospital_request") || navUri.contains("HospitalRequestServlet");
%>
<header class="site-header">
  <div class="container header-inner">
    <a href="<%=navCtx%>/jsp/index.jsp" class="brand-logo">
      <span class="brand-mark" aria-hidden="true">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
          <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/>
          <path d="M8 14h2l1.5-2.5L13 16l1.5-2H16"/>
        </svg>
      </span>
      <span>
        <%=navAppName%>
        <span class="brand-sub">BloodSync Network</span>
      </span>
    </a>

    <nav class="public-nav" id="publicNav" aria-label="Primary Navigation">
      <a href="<%=navCtx%>/jsp/index.jsp" class="<%= navIsHome ? "active" : "" %>">Home</a>
      <a href="<%=navCtx%>/jsp/donor_register.jsp" class="<%= navIsDonor ? "active" : "" %>">Become a Donor</a>
      <a href="<%=navCtx%>/jsp/hospital_request.jsp" class="<%= navIsRequest ? "active" : "" %>">Request Blood</a>
      <a href="<%=navCtx%>/jsp/admin/admin_login.jsp" class="mobile-only-link" style="display:none;">Admin Portal</a>
    </nav>

    <div class="header-actions">
      <a href="<%=navCtx%>/jsp/admin/admin_login.jsp" class="btn btn-secondary btn-sm btn-admin-desktop">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
          <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
          <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
        </svg>
        Admin Portal
      </a>
      <button type="button" class="mobile-menu-btn" id="mobileMenuBtn" aria-label="Toggle navigation" aria-expanded="false">
        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
          <line x1="3" y1="6" x2="21" y2="6"/>
          <line x1="3" y1="12" x2="21" y2="12"/>
          <line x1="3" y1="18" x2="21" y2="18"/>
        </svg>
      </button>
    </div>
  </div>
</header>
<script>
  (function () {
    var btn = document.getElementById('mobileMenuBtn');
    var nav = document.getElementById('publicNav');
    if (btn && nav) {
      var adminLink = nav.querySelector('.mobile-only-link');
      function syncMobileAdminLink() {
        if (adminLink) {
          adminLink.style.display = window.innerWidth <= 768 ? 'block' : 'none';
        }
      }
      syncMobileAdminLink();
      window.addEventListener('resize', syncMobileAdminLink);
      btn.addEventListener('click', function () {
        var expanded = nav.classList.toggle('open');
        btn.setAttribute('aria-expanded', expanded ? 'true' : 'false');
      });
    }
  })();
</script>
