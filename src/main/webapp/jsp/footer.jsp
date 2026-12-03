<%
String footerCtx = request.getContextPath();
String footerApp = application.getInitParameter("appName");
if (footerApp == null || footerApp.isEmpty()) {
    footerApp = "LifeLink";
}
%>
<footer class="site-footer">
  <div class="container footer-inner">
    <div class="footer-brand">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#e11d48" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/>
      </svg>
      <span><%=footerApp%> &mdash; Blood Bank Management System</span>
    </div>

    <div class="footer-links">
      <a href="<%=footerCtx%>/jsp/index.jsp">Home</a>
      <a href="<%=footerCtx%>/jsp/donor_register.jsp">Donor Registration</a>
      <a href="<%=footerCtx%>/jsp/hospital_request.jsp">Hospital Requests</a>
      <a href="<%=footerCtx%>/jsp/admin/admin_login.jsp">Admin Console</a>
    </div>

    <p class="footer-copy">&copy; 2026 <%=footerApp%> | All Rights Reserved</p>
  </div>
</footer>
