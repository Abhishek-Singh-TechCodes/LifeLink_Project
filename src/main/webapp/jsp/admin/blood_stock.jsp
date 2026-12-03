<%@ page import="java.util.List"%>
<%@ page import="in.lifelink.pojo.BloodStockPojo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/jsp/includes/escape.jspf" %>
<%
String ctx = request.getContextPath();
List<BloodStockPojo> bloodStockList = (List<BloodStockPojo>) request.getAttribute("bloodStockList");
String status = (String) request.getAttribute("status");

int sumAvailable = 0;
int sumDonated = 0;
int sumTotal = 0;
int lowGroups = 0;
int maxUnits = 1;

if (bloodStockList != null) {
    for (BloodStockPojo s : bloodStockList) {
        sumAvailable += s.getAvailableUnits();
        sumDonated += s.getDonatedUnits();
        sumTotal += s.getTotalUnits();
        if (s.getAvailableUnits() < 5) {
            lowGroups++;
        }
        if (s.getAvailableUnits() > maxUnits) {
            maxUnits = s.getAvailableUnits();
        }
    }
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Blood Stock &mdash; <%=application.getInitParameter("appName")%></title>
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
          <h1 class="topbar-title">Blood Stock</h1>
        </div>
        <div class="topbar-right">
          <a href="<%=ctx%>/ManageDonors" class="btn btn-primary btn-sm">Log Donor Units</a>
        </div>
      </header>

      <main class="admin-content">
        <div class="page-header-row">
          <div>
            <h2>Live Blood Inventory Ledger</h2>
            <p>Real-time unit availability, dispatched donations, and cumulative stock across all blood groups.</p>
          </div>
        </div>

        <% if ("failed".equals(status)) { %>
        <div class="alert alert-danger" role="alert">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <circle cx="12" cy="12" r="10"/>
            <line x1="12" y1="8" x2="12" y2="12"/>
            <line x1="12" y1="16" x2="12.01" y2="16"/>
          </svg>
          <div>
            <span class="alert-title">Inventory Error</span>
            Unable to load blood stock from the database.
          </div>
        </div>
        <% } %>

        <!-- Summary Strip -->
        <section class="kpi-grid kpi-grid-4">
          <div class="kpi-card">
            <div class="kpi-top">
              <span class="kpi-label">Available Now</span>
              <span class="kpi-icon kpi-icon-emerald" aria-hidden="true">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/></svg>
              </span>
            </div>
            <div class="kpi-value tabular-nums"><%=sumAvailable%></div>
          </div>

          <div class="kpi-card">
            <div class="kpi-top">
              <span class="kpi-label">Dispatched Units</span>
              <span class="kpi-icon kpi-icon-blue" aria-hidden="true">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
              </span>
            </div>
            <div class="kpi-value tabular-nums"><%=sumDonated%></div>
          </div>

          <div class="kpi-card">
            <div class="kpi-top">
              <span class="kpi-label">Cumulative Units</span>
              <span class="kpi-icon kpi-icon-red" aria-hidden="true">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="18" height="18" rx="2"/><line x1="3" y1="9" x2="21" y2="9"/></svg>
              </span>
            </div>
            <div class="kpi-value tabular-nums"><%=sumTotal%></div>
          </div>

          <div class="kpi-card">
            <div class="kpi-top">
              <span class="kpi-label">Low Stock Groups (&lt;5)</span>
              <span class="kpi-icon kpi-icon-amber" aria-hidden="true">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
              </span>
            </div>
            <div class="kpi-value tabular-nums"><%=lowGroups%></div>
          </div>
        </section>

        <!-- Visual Blood Group Cards -->
        <% if (bloodStockList != null && !bloodStockList.isEmpty()) { %>
        <section class="stock-grid" aria-label="Blood Group Stock Cards">
          <%
          for (BloodStockPojo stock : bloodStockList) {
            int avail = stock.getAvailableUnits();
            int pct = (int) Math.round((avail * 100.0) / maxUnits);
            if (avail > 0 && pct < 8) pct = 8;
            String levelBadge = "badge-success";
            String levelLabel = "Healthy";
            String barClass = "healthy";
            if (avail == 0) {
              levelBadge = "badge-danger";
              levelLabel = "Empty";
              barClass = "";
            } else if (avail < 5) {
              levelBadge = "badge-warning";
              levelLabel = "Low Stock";
              barClass = "low";
            }
          %>
          <article class="stock-card">
            <div class="stock-card-head">
              <span class="stock-type-badge"><%=esc(stock.getBloodType())%></span>
              <span class="badge <%=levelBadge%>"><%=levelLabel%></span>
            </div>
            <div class="stock-units-big tabular-nums">
              <%=avail%> <span>units available</span>
            </div>
            <div class="stock-bar-track">
              <div class="stock-bar-fill <%=barClass%>" style="width: <%=pct%>%;"></div>
            </div>
            <div class="stock-card-foot tabular-nums">
              <span>Dispatched: <strong><%=stock.getDonatedUnits()%></strong></span>
              <span>Total: <strong><%=stock.getTotalUnits()%></strong></span>
            </div>
          </article>
          <% } %>
        </section>
        <% } %>

        <!-- Detailed Table -->
        <div class="panel">
          <div class="panel-header">
            <div class="panel-title">Detailed Stock Table</div>
          </div>
          <div class="table-responsive">
            <table class="data-table">
              <thead>
                <tr>
                  <th>Blood Type</th>
                  <th>Available Units</th>
                  <th>Donated / Dispatched Units</th>
                  <th>Total Units</th>
                  <th>Stock Status</th>
                </tr>
              </thead>
              <tbody>
                <%
                if (bloodStockList != null && !bloodStockList.isEmpty()) {
                  for (BloodStockPojo stock : bloodStockList) {
                    int avail = stock.getAvailableUnits();
                    String sBadge = avail == 0 ? "badge-danger" : (avail < 5 ? "badge-warning" : "badge-success");
                    String sLabel = avail == 0 ? "Out of Stock" : (avail < 5 ? "Low Reserve" : "In Stock");
                %>
                <tr>
                  <td><span class="blood-pill"><%=esc(stock.getBloodType())%></span></td>
                  <td class="tabular-nums"><strong><%=avail%></strong></td>
                  <td class="tabular-nums"><%=stock.getDonatedUnits()%></td>
                  <td class="tabular-nums"><%=stock.getTotalUnits()%></td>
                  <td><span class="badge <%=sBadge%> badge-dot"><%=sLabel%></span></td>
                </tr>
                <%
                  }
                } else {
                %>
                <tr>
                  <td colspan="5">
                    <div class="empty-state">
                      <strong>No blood stock records available</strong>
                      Stock rows for blood groups will appear once initialized in the database.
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
        <span>&copy; 2026 <%=application.getInitParameter("appName")%> | Blood Stock</span>
        <span>All 8 ABO/Rh blood types tracked</span>
      </footer>
    </div>
  </div>

  <script src="<%=ctx%>/Javascript/admin.js"></script>
</body>
</html>
