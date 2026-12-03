function setRequestFieldError(inputEl, errorEl, hasError, message) {
  if (!inputEl || !errorEl) return;
  if (hasError) {
    inputEl.classList.add("is-invalid");
    if (message) errorEl.textContent = message;
    errorEl.classList.add("visible");
  } else {
    inputEl.classList.remove("is-invalid");
    errorEl.classList.remove("visible");
  }
}

function validateForm() {
  var hospitalEl = document.getElementById("hospital_name");
  var unitsEl = document.getElementById("units");

  var hospitalErr = document.getElementById("hospitalNameError");
  var unitsErr = document.getElementById("unitsError");

  var hospitalName = hospitalEl ? hospitalEl.value.trim() : "";
  var units = unitsEl ? parseInt(unitsEl.value, 10) : 0;

  var isValid = true;
  var firstInvalid = null;

  if (hospitalName === "") {
    setRequestFieldError(hospitalEl, hospitalErr, true, "Please enter the hospital or medical center name.");
    isValid = false;
    firstInvalid = firstInvalid || hospitalEl;
  } else {
    setRequestFieldError(hospitalEl, hospitalErr, false);
  }

  if (isNaN(units) || units <= 0) {
    setRequestFieldError(unitsEl, unitsErr, true, "Please enter a valid number of units (at least 1).");
    isValid = false;
    firstInvalid = firstInvalid || unitsEl;
  } else {
    setRequestFieldError(unitsEl, unitsErr, false);
  }

  if (firstInvalid) {
    firstInvalid.focus();
  }

  return isValid;
}

document.addEventListener("DOMContentLoaded", function () {
  var hospitalEl = document.getElementById("hospital_name");
  var hospitalErr = document.getElementById("hospitalNameError");
  var unitsEl = document.getElementById("units");
  var unitsErr = document.getElementById("unitsError");

  if (hospitalEl && hospitalErr) {
    hospitalEl.addEventListener("input", function () {
      setRequestFieldError(hospitalEl, hospitalErr, false);
    });
  }

  if (unitsEl && unitsErr) {
    unitsEl.addEventListener("input", function () {
      setRequestFieldError(unitsEl, unitsErr, false);
    });
  }
});
