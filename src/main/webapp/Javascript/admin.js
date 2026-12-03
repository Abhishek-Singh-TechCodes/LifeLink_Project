document.addEventListener("DOMContentLoaded", function () {
  // 1. Mobile Sidebar Drawer
  var sidebar = document.getElementById("adminSidebar");
  var backdrop = document.getElementById("sidebarBackdrop");
  var openBtn = document.getElementById("sidebarOpenBtn");
  var closeBtn = document.getElementById("sidebarCloseBtn");

  function closeSidebar() {
    if (sidebar) sidebar.classList.remove("open");
    if (backdrop) backdrop.classList.remove("open");
  }

  if (openBtn && sidebar) {
    openBtn.addEventListener("click", function () {
      sidebar.classList.add("open");
      if (backdrop) backdrop.classList.add("open");
    });
  }

  if (closeBtn) {
    closeBtn.addEventListener("click", closeSidebar);
  }

  if (backdrop) {
    backdrop.addEventListener("click", closeSidebar);
  }

  // 2. Admin Login Password Visibility Toggle
  var togglePwdBtn = document.getElementById("togglePasswordBtn");
  var pwdInput = document.getElementById("password");
  if (togglePwdBtn && pwdInput) {
    togglePwdBtn.addEventListener("click", function () {
      var isHidden = pwdInput.type === "password";
      pwdInput.type = isHidden ? "text" : "password";
      togglePwdBtn.setAttribute("aria-label", isHidden ? "Hide password" : "Show password");
    });
  }

  // 3. Manage Donors Search & Blood Group Filter
  var donorSearch = document.getElementById("donorSearchInput");
  var donorBloodFilter = document.getElementById("donorBloodFilter");
  var donorsTable = document.getElementById("donorsTable");

  function filterDonors() {
    if (!donorsTable) return;
    var query = donorSearch ? donorSearch.value.trim().toLowerCase() : "";
    var blood = donorBloodFilter ? donorBloodFilter.value : "";
    var rows = donorsTable.querySelectorAll("tbody tr[data-blood]");

    rows.forEach(function (row) {
      var rowBlood = row.getAttribute("data-blood") || "";
      var rowSearch = row.getAttribute("data-search") || "";
      var matchesBlood = !blood || rowBlood === blood;
      var matchesSearch = !query || rowSearch.indexOf(query) !== -1;
      row.style.display = matchesBlood && matchesSearch ? "" : "none";
    });
  }

  if (donorSearch) donorSearch.addEventListener("input", filterDonors);
  if (donorBloodFilter) donorBloodFilter.addEventListener("change", filterDonors);

  // 4. Manage Blood Requests Tabs, Search & Urgency Filter
  var reqSearch = document.getElementById("requestSearchInput");
  var urgencyFilter = document.getElementById("urgencyFilter");
  var statusTabs = document.querySelectorAll(".filter-tab[data-status-filter]");
  var requestsTable = document.getElementById("requestsTable");
  var activeStatusFilter = "";

  function filterRequests() {
    if (!requestsTable) return;
    var query = reqSearch ? reqSearch.value.trim().toLowerCase() : "";
    var urgency = urgencyFilter ? urgencyFilter.value.toLowerCase() : "";
    var rows = requestsTable.querySelectorAll("tbody tr[data-status]");

    rows.forEach(function (row) {
      var rowStatus = row.getAttribute("data-status") || "";
      var rowUrgency = row.getAttribute("data-urgency") || "";
      var rowSearch = row.getAttribute("data-search") || "";

      var matchesStatus = !activeStatusFilter || rowStatus === activeStatusFilter;
      var matchesUrgency = !urgency || rowUrgency === urgency;
      var matchesSearch = !query || rowSearch.indexOf(query) !== -1;

      row.style.display = matchesStatus && matchesUrgency && matchesSearch ? "" : "none";
    });
  }

  if (statusTabs.length > 0) {
    statusTabs.forEach(function (tab) {
      tab.addEventListener("click", function () {
        statusTabs.forEach(function (t) {
          t.classList.remove("active");
        });
        tab.classList.add("active");
        activeStatusFilter = tab.getAttribute("data-status-filter") || "";
        filterRequests();
      });
    });
  }

  if (reqSearch) reqSearch.addEventListener("input", filterRequests);
  if (urgencyFilter) urgencyFilter.addEventListener("change", filterRequests);

  // 5. Custom Delete Confirmation Modal (Manage Donors)
  var confirmModal = document.getElementById("confirmModal");
  var confirmMsg = document.getElementById("confirmModalMessage");
  var confirmCancel = document.getElementById("confirmCancelBtn");
  var confirmProceed = document.getElementById("confirmProceedBtn");
  var pendingForm = null;

  document.querySelectorAll(".confirm-delete-form").forEach(function (form) {
    form.addEventListener("submit", function (e) {
      if (!confirmModal) return;
      e.preventDefault();
      pendingForm = form;
      var donorName = form.getAttribute("data-donor-name") || "this donor";
      if (confirmMsg) {
        confirmMsg.textContent = "Are you sure you want to remove \"" + donorName + "\" from the donor registry? This action cannot be undone.";
      }
      confirmModal.classList.add("open");
    });
  });

  function closeModal() {
    if (confirmModal) confirmModal.classList.remove("open");
    pendingForm = null;
  }

  if (confirmCancel) {
    confirmCancel.addEventListener("click", closeModal);
  }

  if (confirmProceed) {
    confirmProceed.addEventListener("click", function () {
      if (pendingForm) {
        var formToSubmit = pendingForm;
        closeModal();
        formToSubmit.submit();
      }
    });
  }

  if (confirmModal) {
    confirmModal.addEventListener("click", function (e) {
      if (e.target === confirmModal) {
        closeModal();
      }
    });
  }
});
