(function () {
  const D = KC.data;
  const STATUS_FR = { PLANNED: "Planifié", CONFIRMED: "Confirmé", DONE: "Terminé", CANCELLED: "Annulé" };
  const monthNames = {
    "01": "Janvier", "02": "Février", "03": "Mars", "04": "Avril",
    "05": "Mai", "06": "Juin", "07": "Juillet", "08": "Août",
    "09": "Septembre", "10": "Octobre", "11": "Novembre", "12": "Décembre"
  };
  const monthLabel = { "2026-09": "Septembre 2026", "2026-10": "Octobre 2026", "2026-11": "Novembre 2026" };
  /** Jour « aujourd'hui » de la démo (aligné sur les données RDV) */
  const DEMO_TODAY = "2026-09-04";

  const mineAvail = () => D.availabilities.filter((a) => a.doctor.includes("El Fassi"));
  const myAppts = () => D.appointments.filter((a) => a.doctor.includes("El Fassi") && a.status === "CONFIRMED");
  const myConsults = () => D.records.filter((r) => r.doctor.includes("El Fassi") && !r.cancelled);

  function selectedPeriod() {
    const yearRaw = (document.getElementById("filterAvailYear")?.value || "").trim();
    const year = /^\d{4}$/.test(yearRaw) ? yearRaw : "2026";
    const month = document.getElementById("filterAvailMonth")?.value || "09";
    return year + "-" + month;
  }

  function periodLabel(ym) {
    if (monthLabel[ym]) return monthLabel[ym];
    const [y, m] = (ym || "").split("-");
    return ((monthNames[m] || m) + " " + (y || "")).trim();
  }

  function badgeStatus(status) {
    const map = { PLANNED: "b-planned", CONFIRMED: "b-confirmed", DONE: "b-done", CANCELLED: "b-cancelled" };
    return '<span class="badge ' + (map[status] || "") + '">' + (STATUS_FR[status] || status) + "</span>";
  }

  function renderAvail() {
    const period = selectedPeriod();
    const av = mineAvail().filter((a) => a.month === period);
    document.getElementById("nAvail").textContent = av.filter((a) => a.status === "AVAILABLE").length;
    document.getElementById("nToday").textContent = myAppts().filter((a) => a.date === DEMO_TODAY).length;
    document.getElementById("slots").innerHTML = av.map((s) =>
      '<div class="slot"><strong>' + s.day + " · " + s.start + "–" + s.end + "</strong>" +
      '<div style="font-size:.8rem;color:#64748b;margin:6px 0">' + periodLabel(s.month) + "</div>" +
      (s.status === "AVAILABLE" ? '<span class="badge b-ok">Disponible</span>' : '<span class="badge b-off">Indisponible</span>') +
      "</div>"
    ).join("") || '<p class="empty">Aucune disponibilité pour ' + periodLabel(period) + "</p>";
  }

  function renderRdvs() {
    const dateEl = document.getElementById("filterRdvDate");
    const date = (dateEl && dateEl.value) || "";
    const q = (document.getElementById("qRdvPatient")?.value || "").trim().toLowerCase();
    let list = myAppts().sort((a, b) => (a.date + a.time).localeCompare(b.date + b.time));
    if (date) list = list.filter((a) => a.date === date);
    if (q) list = list.filter((a) => (a.patient || "").toLowerCase().includes(q));
    const label = date === DEMO_TODAY ? "aujourd'hui (" + date + ")" : date;
    document.getElementById("rdvCount").textContent = date
      ? list.length + " rendez-vous confirmé(s) — " + label
      : "Choisissez une date ou cliquez sur Aujourd'hui";
    document.getElementById("rdvList").innerHTML = list.map((a) =>
      '<div class="rdv-card"><div class="rdv-time">' + a.time + '</div><div class="grow">' +
      '<div class="who">' + a.patient + " " + badgeStatus(a.status) + "</div>" +
      '<div class="meta">' + a.date + "</div></div></div>"
    ).join("") || '<p class="empty">' + (date ? "Aucun rendez-vous confirmé pour cette date" : "Sélectionnez une date ou cliquez sur Aujourd'hui") + "</p>";
  }

  function openDossier(recordId) {
    const r = D.records.find((x) => x.id == recordId);
    const pdfKey = "record-" + recordId;
    const pdf = KC.consultPdf && KC.consultPdf.get(pdfKey);
    const frame = document.getElementById("ordoFrame");
    const empty = document.getElementById("ordoEmpty");
    document.getElementById("ordoModalTitle").textContent = r
      ? "Dossier — " + r.patient
      : "Dossier — ordonnance";
    document.getElementById("ordoPatientMeta").textContent = r
      ? (r.speciality || "") + " · " + r.date + " · " + r.time + (r.ppr ? " · " + r.ppr : "")
      : "";
    if (pdf && pdf.dataUrl) {
      frame.hidden = false;
      empty.hidden = true;
      frame.src = pdf.dataUrl;
    } else {
      frame.hidden = true;
      frame.removeAttribute("src");
      empty.hidden = false;
      empty.textContent = "Ordonnance pas encore importée";
    }
    document.getElementById("modalOrdonnance").classList.add("open");
  }

  function renderConsultations() {
    const q = (document.getElementById("qConsult").value || "").trim().toLowerCase();
    const list = myConsults()
      .filter((r) => !q || (r.patient + " " + (r.ppr || "")).toLowerCase().includes(q))
      .sort((a, b) => (b.date + b.time).localeCompare(a.date + a.time));
    document.getElementById("consultCount").textContent = list.length + " consultation(s)";
    document.getElementById("consultList").innerHTML = list.map((r) =>
      '<div class="rec-card"><div class="grow">' +
      '<div class="who" style="color:var(--navy)">' + r.patient +
      (r.ppr ? ' <span class="badge b-off">' + r.ppr + "</span>" : "") +
      "</div>" +
      '<div class="meta">' + r.speciality + " — " + r.date + " — " + r.time + "</div>" +
      '</div><div class="rec-actions">' +
      '<button type="button" class="btn btn-primary btn-sm" data-dossier="' + r.id + '">Consulter le dossier</button>' +
      "</div></div>"
    ).join("") || '<p class="empty">Aucune consultation pour vos patients</p>';
  }

  function goToday(switchToAppts) {
    const dateEl = document.getElementById("filterRdvDate");
    if (dateEl) dateEl.value = DEMO_TODAY;
    if (switchToAppts && KC.showView) KC.showView("appointments");
    renderRdvs();
  }

  function render() {
    renderAvail();
    renderRdvs();
    renderConsultations();
  }

  document.getElementById("filterAvailMonth").addEventListener("change", renderAvail);
  document.getElementById("filterAvailYear").addEventListener("input", renderAvail);
  document.getElementById("filterAvailYear").addEventListener("change", renderAvail);
  document.getElementById("filterRdvDate").addEventListener("change", renderRdvs);
  document.getElementById("filterRdvDate").addEventListener("input", renderRdvs);
  document.getElementById("qRdvPatient").addEventListener("input", renderRdvs);
  document.getElementById("btnRdvToday").addEventListener("click", (e) => {
    e.preventDefault();
    goToday(true);
  });
  document.getElementById("qConsult").addEventListener("input", renderConsultations);

  document.body.addEventListener("click", (e) => {
    const dossierBtn = e.target.closest("[data-dossier]");
    if (dossierBtn) {
      openDossier(dossierBtn.dataset.dossier);
      return;
    }
  });

  goToday(false);
  renderAvail();
  renderConsultations();
})();
