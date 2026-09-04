(function () {
  const D = KC.data;
  const STATUS_FR = { PLANNED: "Planifié", CONFIRMED: "Confirmé", DONE: "Terminé", CANCELLED: "Annulé" };
  const monthLabel = { "2026-09": "Septembre 2026", "2026-10": "Octobre 2026", "2026-11": "Novembre 2026" };

  const mineAvail = () => D.availabilities.filter((a) => a.doctor.includes("El Fassi"));
  const myAppts = () => D.appointments.filter((a) => a.doctor.includes("El Fassi") && a.status !== "CANCELLED");
  const myNotes = () => {
    const names = new Set(D.appointments.filter((a) => a.doctor.includes("El Fassi")).map((a) => a.patient));
    return D.notes.filter((n) => names.has(n.patient));
  };

  function badgeStatus(status) {
    const map = { PLANNED: "b-planned", CONFIRMED: "b-confirmed", DONE: "b-done", CANCELLED: "b-cancelled" };
    return '<span class="badge ' + (map[status] || "") + '">' + (STATUS_FR[status] || status) + "</span>";
  }

  function renderAvail() {
    const av = mineAvail();
    document.getElementById("nAvail").textContent = av.filter((a) => a.status === "AVAILABLE").length;
    document.getElementById("nToday").textContent = myAppts().filter((a) => a.status === "PLANNED" || a.status === "CONFIRMED").length;
    document.getElementById("slots").innerHTML = av.map((s) =>
      '<div class="slot"><strong>' + s.day + " · " + s.start + "–" + s.end + "</strong>" +
      '<div style="font-size:.8rem;color:#64748b;margin:6px 0">' + (monthLabel[s.month] || s.month || "") + "</div>" +
      (s.status === "AVAILABLE" ? '<span class="badge b-ok">Disponible</span>' : '<span class="badge b-off">Indisponible</span>') +
      "</div>"
    ).join("") || '<p class="empty">Aucune disponibilité pour le moment</p>';
  }

  function renderRdvs() {
    const list = myAppts().sort((a, b) => (a.date + a.time).localeCompare(b.date + b.time));
    document.getElementById("rdvCount").textContent = list.length + " rendez-vous";
    document.getElementById("rdvList").innerHTML = list.map((a) =>
      '<div class="rdv-card"><div class="rdv-time">' + a.time + '</div><div class="grow">' +
      '<div class="who">' + a.patient + " " + badgeStatus(a.status) + "</div>" +
      '<div class="meta">' + a.date + "</div></div></div>"
    ).join("") || '<p class="empty">Aucun rendez-vous</p>';
  }

  function renderNotes() {
    document.getElementById("noteList").innerHTML = myNotes().map((n) =>
      '<div class="rec-card"><div class="grow">' +
      '<div class="who">Patient : ' + n.patient + "</div>" +
      '<div class="meta">RDV : ' + n.appointment + "</div>" +
      '<div class="meta" style="margin-top:8px;color:var(--navy-d)"><strong>Notes :</strong> ' + n.content + "</div></div>" +
      (n.locked ? '<span class="badge b-off">Verrouillée</span>' : '<span class="badge b-ok">Ouverte</span>') +
      "</div>"
    ).join("") || '<p class="empty">Aucune note</p>';

    document.getElementById("selApptNote").innerHTML = myAppts().map((a) =>
      '<option value="' + a.patient + "|" + a.date + " " + a.time + '">' + a.patient + " — " + a.date + " " + a.time + "</option>"
    ).join("");
  }

  function render() {
    renderAvail();
    renderRdvs();
    renderNotes();
  }

  document.getElementById("formNote").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    const [patient, appointment] = f.appointment.split("|");
    D.notes.push({ id: KC.nextId(D.notes), patient, appointment, content: f.content, locked: false });
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    render();
    KC.toast("Note enregistrée");
  };

  render();
})();
