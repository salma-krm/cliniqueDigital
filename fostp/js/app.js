(function () {
  const toastEl = document.getElementById("toast");

  function toast(msg) {
    if (!toastEl) return alert(msg);
    toastEl.textContent = msg;
    toastEl.classList.add("show");
    setTimeout(() => toastEl.classList.remove("show"), 2200);
  }

  function showView(id) {
    document.querySelectorAll(".view").forEach((v) => v.classList.toggle("active", v.id === id));
    document.querySelectorAll("[data-view]").forEach((b) => b.classList.toggle("active", b.dataset.view === id));
    const title = document.querySelector("[data-view='" + id + "']");
    const h = document.getElementById("pageTitle");
    const s = document.getElementById("pageSub");
    if (h && title) h.textContent = title.dataset.title || title.textContent.trim();
    if (s && title) s.textContent = title.dataset.sub || "";
    const crumb = document.getElementById("crumbCurrent");
    if (crumb && title) crumb.textContent = (title.dataset.title || title.textContent.trim());
    window.scrollTo(0, 0);
  }

  document.querySelectorAll("[data-view]").forEach((el) => {
    el.addEventListener("click", (e) => {
      e.preventDefault();
      showView(el.dataset.view);
    });
  });

  document.querySelectorAll("[data-open]").forEach((el) => {
    el.addEventListener("click", () => document.getElementById(el.dataset.open)?.classList.add("open"));
  });
  document.querySelectorAll("[data-close]").forEach((el) => {
    el.addEventListener("click", () => el.closest(".modal-bg")?.classList.remove("open"));
  });
  document.querySelectorAll(".modal-bg").forEach((bg) => {
    bg.addEventListener("click", (e) => {
      if (e.target === bg) bg.classList.remove("open");
    });
  });

  function badgeStatus(status) {
    const map = { PLANNED: "b-planned", CONFIRMED: "b-confirmed", DONE: "b-done", CANCELLED: "b-cancelled" };
    return '<span class="badge ' + (map[status] || "") + '">' + status + "</span>";
  }

  function nextId(list) {
    return list.reduce((m, x) => Math.max(m, x.id), 0) + 1;
  }

  function bindSearch(inputId, tableId) {
    const input = document.getElementById(inputId);
    const table = document.getElementById(tableId);
    if (!input || !table) return;
    input.addEventListener("input", () => {
      const q = input.value.toLowerCase();
      table.querySelectorAll("tbody tr").forEach((tr) => {
        tr.style.display = tr.textContent.toLowerCase().includes(q) ? "" : "none";
      });
    });
  }

  const PDF_STORE_KEY = "fostp_consult_pdfs";
  const APPOINTMENTS_STORE_KEY = "fostp_appointments";
  const RECORDS_STORE_KEY = "fostp_medical_records";
  const STOCK_STORE_KEY = "fostp_stock";

  try {
    const savedAppointments = JSON.parse(localStorage.getItem(APPOINTMENTS_STORE_KEY) || "null");
    if (Array.isArray(savedAppointments)) window.KC_DATA.appointments = savedAppointments;
    const savedRecords = JSON.parse(localStorage.getItem(RECORDS_STORE_KEY) || "null");
    if (Array.isArray(savedRecords)) window.KC_DATA.records = savedRecords;
    const savedStock = JSON.parse(localStorage.getItem(STOCK_STORE_KEY) || "null");
    if (savedStock && Array.isArray(savedStock.consumables) && Array.isArray(savedStock.equipment)) {
      window.KC_DATA.consumables = savedStock.consumables;
      window.KC_DATA.equipment = savedStock.equipment;
    }
  } catch (e) {
    localStorage.removeItem(APPOINTMENTS_STORE_KEY);
    localStorage.removeItem(RECORDS_STORE_KEY);
    localStorage.removeItem(STOCK_STORE_KEY);
  }

  function saveAppointments() {
    localStorage.setItem(APPOINTMENTS_STORE_KEY, JSON.stringify(window.KC_DATA.appointments));
  }
  function saveRecords() {
    localStorage.setItem(RECORDS_STORE_KEY, JSON.stringify(window.KC_DATA.records));
  }
  function saveStock() {
    localStorage.setItem(STOCK_STORE_KEY, JSON.stringify({
      consumables: window.KC_DATA.consumables,
      equipment: window.KC_DATA.equipment
    }));
  }

  const consultPdf = {
    all() {
      try { return JSON.parse(localStorage.getItem(PDF_STORE_KEY) || "{}"); }
      catch (e) { return {}; }
    },
    get(id) {
      if (!id) return null;
      return this.all()[id] || null;
    },
    set(id, file) {
      const all = this.all();
      all[id] = {
        name: file.name,
        dataUrl: file.dataUrl,
        importedAt: new Date().toISOString(),
        importedBy: "secretaire"
      };
      localStorage.setItem(PDF_STORE_KEY, JSON.stringify(all));
    },
    remove(id) {
      const all = this.all();
      delete all[id];
      localStorage.setItem(PDF_STORE_KEY, JSON.stringify(all));
    }
  };

  window.KC = {
    toast,
    showView,
    badgeStatus,
    nextId,
    bindSearch,
    consultPdf,
    saveAppointments,
    saveRecords,
    saveStock,
    data: window.KC_DATA
  };
})();
