(function () {
  "use strict";

  const topbar = document.querySelector(".topbar");
  if (!topbar) return;

  const savedLanguage = localStorage.getItem("fostp-language") || "fr";
  const actions = document.createElement("div");
  actions.className = "top-actions";
  actions.innerHTML =
    '<div class="language-switcher" aria-label="Choisir la langue">' +
      '<button class="language-button" type="button" data-language="ar" aria-label="العربية"><img src="assets/flags/ma.svg" alt="">AR</button>' +
      '<button class="language-button" type="button" data-language="fr" aria-label="Français"><img src="assets/flags/fr.svg" alt="">FR</button>' +
    "</div>" +
    '<button class="logout-button" type="button" data-logout>' +
      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 17l5-5-5-5M15 12H3M21 19V5a2 2 0 0 0-2-2h-6"/></svg>' +
      '<span>Déconnexion</span>' +
    "</button>";

  function setLanguage(language) {
    document.documentElement.lang = language;
    document.documentElement.dir = language === "ar" ? "rtl" : "ltr";
    localStorage.setItem("fostp-language", language);
    actions.querySelectorAll("[data-language]").forEach(function (button) {
      const active = button.dataset.language === language;
      button.classList.toggle("active", active);
      button.setAttribute("aria-pressed", String(active));
    });
  }

  actions.addEventListener("click", function (event) {
    const languageButton = event.target.closest("[data-language]");
    if (languageButton) setLanguage(languageButton.dataset.language);
    if (event.target.closest("[data-logout]")) window.location.assign("index.html");
  });

  topbar.appendChild(actions);
  setLanguage(savedLanguage);
})();
