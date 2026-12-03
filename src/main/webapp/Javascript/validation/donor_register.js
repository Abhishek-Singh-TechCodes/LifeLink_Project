function setFieldError(inputEl, errorEl, hasError, message) {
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
  var nameEl = document.getElementById("name");
  var cityEl = document.getElementById("city");
  var contactEl = document.getElementById("contact");

  var nameErr = document.getElementById("nameError");
  var cityErr = document.getElementById("cityError");
  var contactErr = document.getElementById("contactError");

  var name = nameEl ? nameEl.value.trim() : "";
  var city = cityEl ? cityEl.value.trim() : "";
  var contact = contactEl ? contactEl.value.trim() : "";

  var isValid = true;
  var firstInvalid = null;

  if (name === "") {
    setFieldError(nameEl, nameErr, true, "Please enter your full name.");
    isValid = false;
    firstInvalid = firstInvalid || nameEl;
  } else {
    setFieldError(nameEl, nameErr, false);
  }

  if (city === "") {
    setFieldError(cityEl, cityErr, true, "Please enter your city.");
    isValid = false;
    firstInvalid = firstInvalid || cityEl;
  } else {
    setFieldError(cityEl, cityErr, false);
  }

  if (!/^\d{10}$/.test(contact)) {
    setFieldError(contactEl, contactErr, true, "Please enter a valid 10-digit numeric contact number.");
    isValid = false;
    firstInvalid = firstInvalid || contactEl;
  } else {
    setFieldError(contactEl, contactErr, false);
  }

  if (firstInvalid) {
    firstInvalid.focus();
  }

  return isValid;
}

document.addEventListener("DOMContentLoaded", function () {
  var fields = [
    { input: "name", error: "nameError" },
    { input: "city", error: "cityError" },
    { input: "contact", error: "contactError" }
  ];

  fields.forEach(function (pair) {
    var inputEl = document.getElementById(pair.input);
    var errorEl = document.getElementById(pair.error);
    if (inputEl && errorEl) {
      inputEl.addEventListener("input", function () {
        if (pair.input === "contact") {
          inputEl.value = inputEl.value.replace(/\D/g, "").slice(0, 10);
        }
        setFieldError(inputEl, errorEl, false);
      });
    }
  });
});
