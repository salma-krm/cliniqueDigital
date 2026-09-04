(function () {
  const D = KC.data;
  const UNIT = "Unité Hay Riad - Rabat";

  const unitDoctors = () => D.doctors.filter((d) => d.unit === UNIT);
  const unitSecs = () => D.secretaries.filter((s) => s.unit === UNIT);
  const unitSpecs = () => D.specialities.filter((s) => (s.units || []).includes(UNIT));
  const doctorNames = () => unitDoctors().map((d) => "Dr. " + d.lastName);
  const unitAppts = () => D.appointments.filter((a) => doctorNames().includes(a.doctor));

  function doctorOf(name) {
    return D.doctors.find((d) => name.includes(d.lastName));
  }

  function renderQueue() {
    const list = unitAppts().filter((a) => a.status !== "CANCELLED").sort((a, b) => (a.date + a.time).localeCompare(b.date + b.time));
    document.getElementById("queueCount").textContent = list.length + " rendez-vous dans l'unité";
    const pending = list.filter((a) => a.visa === "PENDING" || (!a.visa && a.status === "PLANNED"));
    const others = list.filter((a) => !pending.includes(a));

    document.getElementById("queuePending").innerHTML = pending.map((a) => {
      const doc = doctorOf(a.doctor);
      return '<div class="rec-card" style="flex-wrap:wrap">' +
        '<div class="grow"><div class="who">' + a.date + " · " + a.time + " · " + a.patient + "</div>" +
        '<div class="meta">' + (doc ? doc.speciality + " · Dr. " + doc.firstName + " " + doc.lastName : a.doctor) +
        " · " + UNIT.replace("Unité ", "") + "</div></div>" +
        '<span class="badge b-check">À viser</span>' +
        '<div class="rdv-actions" style="width:100%;margin-top:10px">' +
        '<button class="btn btn-primary" data-visa="OK" data-id="' + a.id + '">Confirmer</button>' +
        '<button class="btn-outline" data-postpone="' + a.id + '">Reporter</button>' +
        '<button class="btn-outline" data-cancel="' + a.id + '">Annuler</button></div></div>';
    }).join("");

    document.getElementById("queueDone").innerHTML = others.map((a) => {
      const doc = doctorOf(a.doctor);
      const badge = a.status === "DONE" ? '<span class="badge b-ok">Consulté</span>'
        : '<span class="badge b-confirmed">Confirmé</span>';
      return '<div class="rec-card"><div class="grow"><div class="who">' + (doc ? doc.speciality : "Consultation") + "</div>" +
        '<div class="meta">' + a.date + " · " + a.time + "</div>" +
        '<div class="meta">' + (doc ? "Dr. " + doc.firstName + " " + doc.lastName : a.doctor) + " · " + a.patient +
        " · Rabat — Hay Riad</div></div>" + badge + "</div>";
    }).join("");
  }

  function renderSpecs() {
    document.getElementById("tblSpecs").innerHTML = unitSpecs().map((s) =>
      "<tr><td>" + s.name + "</td><td>" + (s.active !== false ? '<span class="badge b-ok">Active</span>' : '<span class="badge b-off">Désactivée</span>') +
      '</td><td class="actions-cell"><button class="btn btn-sm btn-danger" data-detach="' + s.id + '">Retirer de l\'unité</button></td></tr>'
    ).join("") || '<tr><td colspan="3" class="empty">Aucune spécialité</td></tr>';
    document.getElementById("selDocSpec").innerHTML = unitSpecs().filter((s) => s.active !== false)
      .map((s) => "<option>" + s.name + "</option>").join("");
  }

  function renderStocks() {
    document.getElementById("tblConsumables").innerHTML = D.consumables.map((c) =>
      "<tr><td><strong>" + c.ref + "</strong><br><span style='color:#64748b;font-size:.8rem'>" + c.category +
      "</span></td><td><strong>" + c.name + '</strong></td><td class="qty">' + c.qty +
      '</td><td><button class="btn-outline" data-qty-c="' + c.id + '">Modifier qté</button></td></tr>'
    ).join("");
    const eqs = D.equipment.filter((e) => e.unit === UNIT);
    document.getElementById("tblEquipment").innerHTML = eqs.map((e) =>
      "<tr><td><strong>" + e.ref + "</strong><br><span style='color:#64748b;font-size:.8rem'>" + e.category +
      "</span></td><td><strong>" + e.name + "</strong><br>" +
      (e.status === "MAINTENANCE" ? '<span class="badge b-check">En panne</span>' : '<span class="badge b-ok">Opérationnel</span>') +
      '</td><td class="qty">' + e.qty + '</td><td class="qty">' + e.inService +
      '</td><td class="qty warn">' + e.maintenance + "</td><td>" + e.unit +
      '</td><td><button class="btn-outline" data-eq-maint="' + e.id + '">Mettre en maintenance</button></td></tr>'
    ).join("") || '<tr><td colspan="7" class="empty">Aucun matériel affecté à cette unité</td></tr>';
  }

  function renderPlanning() {
    const names = doctorNames();
    const list = D.availabilities.filter((s) => names.includes(s.doctor));
    document.getElementById("planSlots").innerHTML = list.map((s) => {
      const doc = doctorOf(s.doctor);
      return '<div class="slot"><strong>' + (doc ? "Dr. " + doc.firstName + " " + doc.lastName : s.doctor) + "</strong>" +
        "<div>" + s.day + " · " + s.start + "–" + s.end + "</div>" +
        (s.status === "AVAILABLE" ? '<span class="badge b-ok">Disponible</span>' : '<span class="badge b-off">Indisponible</span>') +
        "</div>";
    }).join("") || '<p class="empty">Aucun créneau</p>';
  }

  function renderStats() {
    const appts = unitAppts();
    const pending = appts.filter((a) => a.visa === "PENDING" || (!a.visa && a.status === "PLANNED")).length;
    const items = [
      ["ic-tan", "Médecins", unitDoctors().filter((d) => d.active !== false).length],
      ["ic-blue", "Secrétaires", unitSecs().filter((s) => s.active !== false).length],
      ["ic-green", "Spécialités", unitSpecs().length],
      ["ic-red", "RDV à viser", pending],
      ["ic-green", "Consultations réalisées", appts.filter((a) => a.status === "DONE").length],
      ["ic-blue", "RDV confirmés", appts.filter((a) => a.status === "CONFIRMED" || a.visa === "OK").length]
    ];
    document.getElementById("unitStats").innerHTML = items.map(([c, l, n]) =>
      '<div class="stat"><div class="stat-ic ' + c + '">' + n + '</div><div class="l">' + l + "</div></div>"
    ).join("");
    document.getElementById("unitAlert").textContent = pending
      ? pending + " rendez-vous en attente de visa."
      : "Aucune alerte.";
    document.getElementById("tabDocs").textContent = "Médecins (" + unitDoctors().length + ")";
    document.getElementById("tabSecs").textContent = "Secrétaires (" + unitSecs().length + ")";
  }

  let teamTab = "doctors";

  function renderTeam() {
    const list = teamTab === "doctors" ? unitDoctors() : unitSecs();
    document.getElementById("btnAddDoc").style.display = teamTab === "doctors" ? "" : "none";
    document.getElementById("btnAddSec").style.display = teamTab === "secretaries" ? "" : "none";
    document.getElementById("teamList").innerHTML = list.map((p) =>
      '<div class="rec-card"><div class="grow"><div class="who">' +
      (teamTab === "doctors" ? "Dr. " : "") + p.firstName + " " + p.lastName + "</div>" +
      '<div class="meta">' + (p.speciality || "Secrétariat") + " · " + p.email + (p.phone ? " · " + p.phone : "") + "</div></div>" +
      (p.active !== false ? '<span class="badge b-ok">Compte actif</span>' : '<span class="badge b-off">Désactivé</span>') +
      '<button class="btn-outline" data-toggle-member="' + teamTab + '-' + p.id + '">' +
      (p.active !== false ? "Désactiver" : "Activer") + "</button></div>"
    ).join("") || '<p class="empty">Aucun membre</p>';
  }

  function refresh() {
    renderQueue();
    renderSpecs();
    renderStocks();
    renderPlanning();
    renderStats();
    renderTeam();
  }

  document.querySelectorAll("[data-stock]").forEach((b) => {
    b.onclick = () => {
      document.querySelectorAll("[data-stock]").forEach((x) => x.classList.toggle("active", x === b));
      document.getElementById("paneConsumables").classList.toggle("active", b.dataset.stock === "consumables");
      document.getElementById("paneEquipment").classList.toggle("active", b.dataset.stock === "equipment");
    };
  });
  document.querySelectorAll("[data-team]").forEach((b) => {
    b.onclick = () => {
      teamTab = b.dataset.team;
      document.querySelectorAll("[data-team]").forEach((x) => x.classList.toggle("active", x === b));
      renderTeam();
    };
  });

  document.getElementById("formSpec").onsubmit = (e) => {
    e.preventDefault();
    const name = new FormData(e.target).get("name").trim();
    const exist = D.specialities.find((s) => s.name.toLowerCase() === name.toLowerCase());
    if (exist) {
      if (!exist.units.includes(UNIT)) exist.units.push(UNIT);
      exist.active = true;
    } else {
      D.specialities.push({ id: KC.nextId(D.specialities), name, units: [UNIT], active: true });
    }
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    refresh();
    KC.toast("Spécialité ajoutée à l'unité");
  };

  document.getElementById("formDoctor").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    D.doctors.push({ id: KC.nextId(D.doctors), unit: UNIT, active: true, ...f });
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    refresh();
    KC.toast("Médecin créé dans l'unité");
  };

  document.getElementById("formSec").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    D.secretaries.push({ id: KC.nextId(D.secretaries), unit: UNIT, active: true, ...f });
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    refresh();
    KC.toast("Secrétaire créée dans l'unité");
  };

  document.body.addEventListener("click", (e) => {
    const visa = e.target.closest("[data-visa]");
    if (visa) {
      const a = D.appointments.find((x) => x.id == visa.dataset.id);
      if (a) { a.visa = "OK"; a.status = "CONFIRMED"; }
      refresh(); KC.toast("Rendez-vous confirmé (visa)");
    }
    if (e.target.dataset.postpone) KC.toast("Report — choisissez une nouvelle date");
    if (e.target.dataset.cancel) {
      const a = D.appointments.find((x) => x.id == e.target.dataset.cancel);
      if (a) { a.status = "CANCELLED"; a.visa = "NO"; }
      refresh(); KC.toast("Rendez-vous annulé");
    }
    if (e.target.dataset.detach) {
      const s = D.specialities.find((x) => x.id == e.target.dataset.detach);
      if (s) s.units = (s.units || []).filter((u) => u !== UNIT);
      refresh(); KC.toast("Spécialité retirée de l'unité");
    }
    if (e.target.dataset.qtyC) {
      const c = D.consumables.find((x) => x.id == e.target.dataset.qtyC);
      const n = prompt("Nouvelle quantité", c ? c.qty : "");
      if (n !== null && c) { c.qty = Number(n) || c.qty; renderStocks(); KC.toast("Quantité mise à jour"); }
    }
    if (e.target.dataset.eqMaint) {
      const eq = D.equipment.find((x) => x.id == e.target.dataset.eqMaint);
      if (eq) { eq.status = "MAINTENANCE"; eq.maintenance = Math.max(1, eq.maintenance); }
      renderStocks(); KC.toast("Mis en maintenance");
    }
    if (e.target.dataset.toggleMember) {
      const [kind, id] = e.target.dataset.toggleMember.split("-");
      const list = kind === "doctors" ? D.doctors : D.secretaries;
      const p = list.find((x) => x.id == id);
      if (p) p.active = p.active === false;
      refresh(); KC.toast(p && p.active !== false ? "Compte activé" : "Compte désactivé");
    }
  });

  refresh();
})();
