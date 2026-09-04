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

  const EDIT_ICON = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4 12.5-12.5z"/></svg>';

  function remainingQty(c) {
    return Math.max(0, (Number(c.baseQty) || 0) - (Number(c.consumed) || 0));
  }

  function syncConsRemaining() {
    const base = Number(document.getElementById("consBaseQty").value) || 0;
    const consumed = Number(document.getElementById("consConsumed").value) || 0;
    document.getElementById("consRemaining").value = Math.max(0, base - consumed);
  }

  function openConsumableModal(c) {
    if (!c) return;
    document.getElementById("consId").value = c.id;
    document.getElementById("consRef").value = c.ref || "";
    document.getElementById("consName").value = c.name || "";
    document.getElementById("consBaseQty").value = c.baseQty ?? c.qty ?? 0;
    document.getElementById("consConsumed").value = c.consumed ?? 0;
    syncConsRemaining();
    document.getElementById("modalConsumable").classList.add("open");
  }

  function syncEqService() {
    const qtyEl = document.getElementById("eqQty");
    const maintEl = document.getElementById("eqMaintenance");
    const serviceEl = document.getElementById("eqInService");
    if (!qtyEl || !maintEl || !serviceEl) return;
    const qty = Math.max(0, Number(qtyEl.value) || 0);
    let maintenance = Math.max(0, Number(maintEl.value) || 0);
    if (maintenance > qty) {
      maintenance = qty;
      maintEl.value = maintenance;
    }
    serviceEl.value = Math.max(0, qty - maintenance);
  }

  function openEquipmentModal(eq) {
    document.getElementById("eqModalTitle").textContent = eq ? "Modifier le matériel" : "Ajouter un matériel";
    document.getElementById("eqId").value = eq ? eq.id : "";
    document.getElementById("eqRef").value = eq ? (eq.ref || "") : "";
    document.getElementById("eqName").value = eq ? (eq.name || "") : "";
    document.getElementById("eqQty").value = eq ? (eq.qty ?? 0) : 1;
    document.getElementById("eqMaintenance").value = eq ? (eq.maintenance ?? 0) : 0;
    syncEqService();
    document.getElementById("modalEquipment").classList.add("open");
  }

  function renderStocks() {
    const consumables = D.consumables.filter((c) => c.unit === UNIT);
    document.getElementById("tblConsumables").innerHTML = consumables.map((c) => {
      const rest = remainingQty(c);
      return "<tr><td><strong>" + c.ref + "</strong></td><td><strong>" + c.name + '</strong></td><td class="qty">' + (c.baseQty ?? c.qty ?? 0) +
        '</td><td class="qty">' + (c.consumed ?? 0) +
        '</td><td class="qty' + (rest <= 20 ? " warn" : "") + '">' + rest +
        '</td><td class="actions-cell"><button type="button" class="btn-icon" data-edit-cons="' + c.id + '" title="Modifier">' + EDIT_ICON + "</button></td></tr>";
    }).join("") || '<tr><td colspan="6" class="empty">Aucun consommable pour cette unité</td></tr>';
    const eqs = D.equipment.filter((e) => e.unit === UNIT);
    document.getElementById("tblEquipment").innerHTML = eqs.map((e) =>
      "<tr><td><strong>" + e.ref + "</strong></td><td><strong>" + e.name + "</strong>" +
      '</td><td class="qty">' + e.qty + '</td><td class="qty">' + e.inService +
      '</td><td class="qty warn">' + e.maintenance + "</td><td>" + e.unit +
      '</td><td class="actions-cell"><button type="button" class="btn-icon" data-edit-eq="' + e.id + '" title="Modifier">' + EDIT_ICON + "</button></td></tr>"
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
    const editCons = e.target.closest("[data-edit-cons]");
    if (editCons) {
      openConsumableModal(D.consumables.find((x) => x.id == editCons.dataset.editCons));
      return;
    }
    const editEq = e.target.closest("[data-edit-eq]");
    if (editEq) {
      openEquipmentModal(D.equipment.find((x) => x.id == editEq.dataset.editEq));
      return;
    }
    if (e.target.dataset.toggleMember) {
      const [kind, id] = e.target.dataset.toggleMember.split("-");
      const list = kind === "doctors" ? D.doctors : D.secretaries;
      const p = list.find((x) => x.id == id);
      if (p) p.active = p.active === false;
      refresh(); KC.toast(p && p.active !== false ? "Compte activé" : "Compte désactivé");
    }
  });

  document.getElementById("consBaseQty").addEventListener("input", syncConsRemaining);
  document.getElementById("consConsumed").addEventListener("input", syncConsRemaining);

  document.getElementById("formConsumable").onsubmit = (e) => {
    e.preventDefault();
    const id = Number(document.getElementById("consId").value);
    const c = D.consumables.find((x) => x.id === id);
    if (!c) return;
    const baseQty = Math.max(0, Number(document.getElementById("consBaseQty").value) || 0);
    let consumed = Math.max(0, Number(document.getElementById("consConsumed").value) || 0);
    if (consumed > baseQty) consumed = baseQty;
    c.ref = document.getElementById("consRef").value.trim();
    c.name = document.getElementById("consName").value.trim();
    c.baseQty = baseQty;
    c.consumed = consumed;
    delete c.qty;
    document.getElementById("modalConsumable").classList.remove("open");
    renderStocks();
    KC.toast("Produit mis à jour");
  };

  document.getElementById("formEquipment").onsubmit = (e) => {
    e.preventDefault();
    syncEqService();
    const id = document.getElementById("eqId").value;
    const payload = {
      ref: document.getElementById("eqRef").value.trim(),
      name: document.getElementById("eqName").value.trim(),
      qty: Math.max(0, Number(document.getElementById("eqQty").value) || 0),
      maintenance: Math.max(0, Number(document.getElementById("eqMaintenance").value) || 0),
      unit: UNIT
    };
    payload.inService = Math.max(0, payload.qty - payload.maintenance);
    payload.status = payload.maintenance > 0 ? "MAINTENANCE" : "OK";
    if (id) {
      const eq = D.equipment.find((x) => x.id == id);
      if (!eq) return;
      Object.assign(eq, payload);
      KC.toast("Matériel mis à jour");
    } else {
      D.equipment.push({ id: KC.nextId(D.equipment), category: "Équipement", ...payload });
      KC.toast("Matériel ajouté");
    }
    document.getElementById("modalEquipment").classList.remove("open");
    renderStocks();
  };

  document.getElementById("btnAddEquipment").onclick = () => openEquipmentModal(null);

  document.getElementById("eqQty").addEventListener("input", syncEqService);
  document.getElementById("eqMaintenance").addEventListener("input", syncEqService);

  refresh();
})();
