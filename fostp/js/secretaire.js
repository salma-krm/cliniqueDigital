(function () {
  const D = KC.data;
  const DAYS = ["Dimanche", "Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi", "Samedi"];
  const MONTHS = ["janvier", "février", "mars", "avril", "mai", "juin", "juillet", "août", "septembre", "octobre", "novembre", "décembre"];

  let cursor = new Date(2026, 8, 3);
  let mode = "day";

  function iso(d) {
    const z = (n) => String(n).padStart(2, "0");
    return d.getFullYear() + "-" + z(d.getMonth() + 1) + "-" + z(d.getDate());
  }
  function labelDate(d) {
    return DAYS[d.getDay()] + " " + d.getDate() + " " + MONTHS[d.getMonth()] + " " + d.getFullYear();
  }
  function doctorOf(name) {
    return D.doctors.find((d) => name.includes(d.lastName));
  }
  function attendBadge(a) {
    if (a.attendance === "PRESENT") return '<span class="badge b-present">Adhérent présent</span>';
    if (a.attendance === "ABSENT") return '<span class="badge b-absent">Absent</span>';
    if (a.attendance === "TO_CHECK") return '<span class="badge b-check">À constater</span>';
    return '<span class="badge b-planned">Planifié</span>';
  }

  function docOptions(allLabel) {
    return (allLabel ? '<option value="">' + allLabel + "</option>" : "") +
      D.doctors.map((d) => '<option value="Dr. ' + d.lastName + '">Dr. ' + d.firstName + " " + d.lastName + "</option>").join("");
  }

  function fillSelects() {
    document.getElementById("calDoctor").innerHTML = docOptions("Tous les médecins");
    document.getElementById("recDoctor").innerHTML = docOptions("Tous les médecins");
    document.getElementById("selAvailDoctor").innerHTML = docOptions("");
    document.getElementById("billDoctor").innerHTML = docOptions("");
    document.getElementById("recSpec").innerHTML = '<option value="">Toutes les spécialités</option>' +
      D.specialities.filter((s) => s.active !== false).map((s) => "<option>" + s.name + "</option>").join("");
    document.getElementById("filterAvailSpec").innerHTML = document.getElementById("recSpec").innerHTML;
    document.getElementById("filterAvailUnit").innerHTML = '<option value="">Toutes les unités</option>' +
      D.units.filter((u) => u.active !== false).map((u) => '<option value="' + u.name + '">' + u.name + "</option>").join("");
  }

  function filteredRdvs() {
    const doc = document.getElementById("calDoctor").value;
    return D.appointments.filter((a) => {
      if (a.status === "CANCELLED") return false;
      if (doc && a.doctor !== doc) return false;
      if (mode === "day") return a.date === iso(cursor);
      if (mode === "week") {
        const start = new Date(cursor);
        start.setDate(cursor.getDate() - cursor.getDay() + 1);
        const end = new Date(start);
        end.setDate(start.getDate() + 6);
        return a.date >= iso(start) && a.date <= iso(end);
      }
      return a.date.slice(0, 7) === iso(cursor).slice(0, 7);
    }).sort((a, b) => (a.date + a.time).localeCompare(b.date + b.time));
  }

  function renderAgenda() {
    document.getElementById("calTitle").textContent = mode === "month"
      ? MONTHS[cursor.getMonth()] + " " + cursor.getFullYear()
      : labelDate(cursor);
    const list = filteredRdvs();
    document.getElementById("rdvCount").textContent = list.length + " rendez-vous";
    const box = document.getElementById("rdvList");

    if (mode === "month") {
      const byDay = {};
      list.forEach((a) => { byDay[a.date] = (byDay[a.date] || 0) + 1; });
      box.innerHTML = '<div class="week-col">' + Object.keys(byDay).sort().map((d) =>
        '<div class="week-day" data-jump="' + d + '"><strong>' + d.slice(8) + " " + MONTHS[Number(d.slice(5, 7)) - 1] +
        "</strong>" + byDay[d] + " rendez-vous</div>"
      ).join("") + "</div>";
      return;
    }
    if (mode === "week") {
      const byDay = {};
      list.forEach((a) => { (byDay[a.date] = byDay[a.date] || []).push(a); });
      box.innerHTML = '<div class="week-col">' + Object.keys(byDay).sort().map((d) =>
        '<div class="week-day" data-jump="' + d + '"><strong>' + d + "</strong>" +
        byDay[d].map((a) => "<div>" + a.time + " · " + a.patient + "</div>").join("") + "</div>"
      ).join("") + "</div>";
      return;
    }

    box.innerHTML = list.map((a) => {
      const doc = doctorOf(a.doctor);
      return '<div class="rdv-card"><div class="rdv-time">' + a.time + '</div><div class="grow">' +
        '<div class="who">' + a.patient + " " + attendBadge(a) + "</div>" +
        '<div class="meta">' + (doc ? doc.speciality + " · Dr. " + doc.firstName + " " + doc.lastName : a.doctor) + "</div></div>" +
        '<div class="rdv-actions">' +
        '<button class="btn-outline" data-att="PRESENT" data-id="' + a.id + '">Présent</button>' +
        '<button class="btn-outline" data-att="ABSENT" data-id="' + a.id + '">Absent</button>' +
        '<button class="btn-outline" data-postpone="' + a.id + '">Reporter</button></div></div>';
    }).join("") || '<p class="empty">Aucun rendez-vous pour cette date</p>';
  }

  function renderRecords() {
    const q = (document.getElementById("qRecord").value || "").toLowerCase();
    const doc = document.getElementById("recDoctor").value;
    const spec = document.getElementById("recSpec").value;
    const list = D.records.filter((r) => {
      const hay = (r.patient + " " + r.ppr).toLowerCase();
      if (q && !hay.includes(q)) return false;
      if (doc && r.doctor !== doc) return false;
      if (spec && r.speciality !== spec) return false;
      return true;
    });
    document.getElementById("recCount").textContent = list.length + " consultation(s)";
    document.getElementById("recList").innerHTML = list.map((r) => {
      const pdfKey = "record-" + r.id;
      const pdf = KC.consultPdf.get(pdfKey);
      return '<div class="rec-card"><div class="grow"><div class="who" style="color:var(--navy)">' + r.patient +
        ' <span class="badge b-off">' + r.ppr + "</span>" +
        (r.cancelled ? ' <span class="badge b-off">Annulée</span>' : "") +
        (pdf ? ' <span class="badge b-ok">PDF importé</span>' : ' <span class="badge b-check">PDF manquant</span>') +
        "</div>" +
        '<div class="meta">' + r.doctor + " — " + r.speciality + " — " + r.date + " — " + r.time + "</div>" +
        '<div class="meta">' + (pdf ? pdf.name + " · importé par la secrétaire" : "Aucun PDF de consultation rattaché") +
        " — " + r.acts + " acte(s)</div></div>" +
        '<div class="rec-actions">' +
        '<button type="button" class="btn-outline" data-import-pdf="' + pdfKey + '">Importer PDF</button>' +
        (pdf
          ? '<button type="button" class="btn-outline" data-view-import-pdf="' + pdfKey + '">Voir PDF</button>'
          : "") +
        "</div></div>";
    }).join("") || '<p class="empty">Aucun dossier</p>';
  }

  function renderSlots() {
    const q = (document.getElementById("qDoctorAvail").value || "").toLowerCase();
    const month = document.getElementById("filterAvailMonth").value;
    const spec = document.getElementById("filterAvailSpec").value;
    const unit = document.getElementById("filterAvailUnit").value;
    const monthLabel = { "2026-09": "Septembre 2026", "2026-10": "Octobre 2026", "2026-11": "Novembre 2026" };
    const list = D.availabilities.filter((s) => {
      const doc = doctorOf(s.doctor);
      const name = ((doc ? doc.firstName + " " + doc.lastName : "") + " " + s.doctor).toLowerCase();
      if (q && !name.includes(q)) return false;
      if (month && s.month !== month) return false;
      if (spec && (!doc || doc.speciality !== spec)) return false;
      if (unit && (!doc || doc.unit !== unit)) return false;
      return true;
    });
    document.getElementById("slots").innerHTML = list.map((s) => {
      const doc = doctorOf(s.doctor);
      return '<div class="slot"><strong>' + (doc ? "Dr. " + doc.firstName + " " + doc.lastName : s.doctor) + "</strong>" +
        "<div>" + s.day + " · " + s.start + "–" + s.end + "</div>" +
        '<div style="font-size:.8rem;color:#64748b;margin:6px 0">' +
        (doc ? doc.speciality + " · " + doc.unit : "") +
        (s.month ? " · " + (monthLabel[s.month] || s.month) : "") + "</div>" +
        (s.status === "AVAILABLE" ? '<span class="badge b-ok">Disponible</span>' : '<span class="badge b-off">Indisponible</span>') +
        "</div>";
    }).join("") || '<p class="empty">Aucune disponibilité pour ces critères</p>';
  }

  let lastCalc = null;
  const RATE = 1200;

  function calculateBilling() {
    const docVal = document.getElementById("billDoctor").value;
    const period = document.getElementById("billMonth").value;
    const doc = D.doctors.find((d) => "Dr. " + d.lastName === docVal);
    const list = D.appointments.filter((a) => a.doctor === docVal && a.date.slice(0, 7) === period && a.status !== "CANCELLED");
    const presentDays = new Set(list.filter((a) => a.attendance === "PRESENT" || a.status === "DONE").map((a) => a.date));
    const worked = presentDays.size || new Set(list.map((a) => a.date)).size;
    const absDoc = 0;
    const done = list.filter((a) => a.attendance === "PRESENT" || a.status === "DONE").length;
    const missed = list.filter((a) => a.attendance === "ABSENT").length;
    const amount = worked * RATE;
    lastCalc = {
      doctor: doc ? "Dr. " + doc.firstName + " " + doc.lastName : docVal,
      period: period,
      worked: worked,
      absDoc: absDoc,
      done: done,
      missed: missed,
      amount: amount
    };
    renderBillStats();
    KC.toast("Calcul effectué");
  }

  function renderBillStats() {
    const c = lastCalc || { worked: 0, absDoc: 0, done: 0, missed: 0, amount: 0 };
    const items = [
      ["ic-blue", "Jours travaillés", c.worked],
      ["ic-red", "Absences médecin", c.absDoc],
      ["ic-tan", "Consultations réalisées", c.done],
      ["ic-red", "Rendez-vous non honorés (adhérent absent)", c.missed],
      ["ic-green", "Montant dû", c.amount.toLocaleString("fr-FR") + " MAD"]
    ];
    document.getElementById("billStats").innerHTML = items.map(([cls, l, n]) =>
      '<div class="stat"><div class="stat-ic ' + cls + '">' + n + '</div><div class="l">' + l + "</div></div>"
    ).join("");
    document.getElementById("tblInvoices").innerHTML = D.invoices.length
      ? D.invoices.map((i) => "<tr><td>" + i.doctor + "</td><td>" + i.period + "</td><td>" + i.worked + "</td><td>" + i.amount.toLocaleString("fr-FR") + " MAD</td><td>" + i.sent + "</td></tr>").join("")
      : '<tr><td colspan="5" class="empty">Aucune facture envoyée pour le moment.</td></tr>';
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
    const sel = document.getElementById("eqUnit");
    sel.innerHTML = D.units.filter((u) => u.active !== false).map((u) => '<option value="' + u.name + '">' + u.name + "</option>").join("");
    document.getElementById("eqModalTitle").textContent = eq ? "Modifier le matériel" : "Ajouter un matériel";
    document.getElementById("eqId").value = eq ? eq.id : "";
    document.getElementById("eqRef").value = eq ? (eq.ref || "") : "";
    document.getElementById("eqName").value = eq ? (eq.name || "") : "";
    document.getElementById("eqQty").value = eq ? (eq.qty ?? 0) : 1;
    document.getElementById("eqMaintenance").value = eq ? (eq.maintenance ?? 0) : 0;
    syncEqService();
    if (eq && [...sel.options].some((o) => o.value === eq.unit)) sel.value = eq.unit;
    document.getElementById("modalEquipment").classList.add("open");
  }

  function renderStocks() {
    document.getElementById("tblConsumables").innerHTML = D.consumables.map((c) => {
      const rest = remainingQty(c);
      return "<tr><td><strong>" + c.ref + "</strong></td><td><strong>" + c.name + '</strong></td><td class="qty">' + (c.baseQty ?? c.qty ?? 0) +
        '</td><td class="qty">' + (c.consumed ?? 0) +
        '</td><td class="qty' + (rest <= 20 ? " warn" : "") + '">' + rest +
        '</td><td class="actions-cell"><button type="button" class="btn-icon" data-edit-cons="' + c.id + '" title="Modifier">' + EDIT_ICON + "</button></td></tr>";
    }).join("") || '<tr><td colspan="6" class="empty">Aucun consommable</td></tr>';
    document.getElementById("tblEquipment").innerHTML = D.equipment.map((e) =>
      "<tr><td><strong>" + e.ref + "</strong></td><td><strong>" + e.name + "</strong>" +
      '</td><td class="qty">' + e.qty + '</td><td class="qty">' + e.inService +
      '</td><td class="qty warn">' + e.maintenance + "</td><td>" + e.unit +
      '</td><td class="actions-cell"><button type="button" class="btn-icon" data-edit-eq="' + e.id + '" title="Modifier">' + EDIT_ICON + "</button></td></tr>"
    ).join("") || '<tr><td colspan="7" class="empty">Aucun matériel</td></tr>';
  }

  function renderPatients() {
    document.querySelector("#tblPatients tbody").innerHTML = D.patients.map((p) =>
      "<tr><td>" + p.firstName + " " + p.lastName + "</td><td>" + (p.ppr || "—") + "</td><td>" + p.email +
      "</td><td>" + p.cin + "</td><td>" + p.phone + "</td><td>" + p.blood + "</td>" +
      "<td>" + (p.active !== false ? '<span class="badge b-ok">Actif</span>' : '<span class="badge b-off">Désactivé</span>') + "</td>" +
      '<td class="actions-cell"><button class="btn btn-sm ' + (p.active !== false ? "btn-danger" : "btn-primary") +
      '" data-toggle-patient="' + p.id + '">' + (p.active !== false ? "Désactiver" : "Activer") + "</button></td></tr>"
    ).join("");
  }

  function refresh() {
    fillSelects();
    renderAgenda();
    renderSlots();
    renderRecords();
    renderStocks();
    renderPatients();
    renderBillStats();
  }

  document.getElementById("calPrev").onclick = () => {
    if (mode === "month") cursor.setMonth(cursor.getMonth() - 1);
    else cursor.setDate(cursor.getDate() - (mode === "week" ? 7 : 1));
    renderAgenda();
  };
  document.getElementById("calNext").onclick = () => {
    if (mode === "month") cursor.setMonth(cursor.getMonth() + 1);
    else cursor.setDate(cursor.getDate() + (mode === "week" ? 7 : 1));
    renderAgenda();
  };
  document.getElementById("calToday").onclick = () => { cursor = new Date(2026, 8, 3); renderAgenda(); };
  document.getElementById("calDoctor").onchange = renderAgenda;
  document.querySelectorAll("#calMode [data-mode]").forEach((b) => {
    b.onclick = () => {
      mode = b.dataset.mode;
      document.querySelectorAll("#calMode [data-mode]").forEach((x) => x.classList.toggle("active", x === b));
      renderAgenda();
    };
  });

  document.getElementById("qRecord").oninput = renderRecords;
  document.getElementById("recDoctor").onchange = renderRecords;
  document.getElementById("recSpec").onchange = renderRecords;

  document.querySelectorAll("[data-stock]").forEach((b) => {
    b.onclick = () => {
      document.querySelectorAll("[data-stock]").forEach((x) => x.classList.toggle("active", x === b));
      document.getElementById("paneConsumables").classList.toggle("active", b.dataset.stock === "consumables");
      document.getElementById("paneEquipment").classList.toggle("active", b.dataset.stock === "equipment");
    };
  });

  document.getElementById("formAvail").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    D.availabilities.push({ id: KC.nextId(D.availabilities), status: "AVAILABLE", ...f });
    e.target.closest(".modal-bg").classList.remove("open");
    renderSlots();
    KC.toast("Disponibilité ajoutée");
  };

  function genTempPassword() {
    const chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789@#$";
    let out = "";
    for (let i = 0; i < 10; i++) out += chars[Math.floor(Math.random() * chars.length)];
    return out;
  }

  document.querySelector('[data-open="modalPatient"]')?.addEventListener("click", () => {
    document.getElementById("patPassword").value = genTempPassword();
  });

  document.getElementById("btnGenPatPass")?.addEventListener("click", () => {
    document.getElementById("patPassword").value = genTempPassword();
  });

  document.getElementById("formPatient").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    D.patients.push({
      id: KC.nextId(D.patients),
      firstName: f.firstName.trim(),
      lastName: f.lastName.trim(),
      email: f.email.trim(),
      cin: f.cin.trim(),
      phone: (f.phone || "").trim(),
      ppr: f.ppr,
      blood: f.blood,
      password: f.password.trim(),
      active: true,
      mustChangePassword: true
    });
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    renderPatients();
    KC.toast("Patient créé — mot de passe temporaire prêt");
  };

  document.body.addEventListener("click", (e) => {
    const jump = e.target.closest("[data-jump]");
    if (jump) {
      const [y, m, d] = jump.dataset.jump.split("-").map(Number);
      cursor = new Date(y, m - 1, d);
      mode = "day";
      document.querySelectorAll("#calMode [data-mode]").forEach((x) => x.classList.toggle("active", x.dataset.mode === "day"));
      renderAgenda();
      return;
    }
    const importBtn = e.target.closest("[data-import-pdf]");
    if (importBtn) {
      const input = document.getElementById("pdfFileInput");
      input.dataset.targetKey = importBtn.dataset.importPdf;
      input.value = "";
      input.click();
      return;
    }
    const viewPdf = e.target.closest("[data-view-import-pdf]");
    if (viewPdf) {
      const pdf = KC.consultPdf.get(viewPdf.dataset.viewImportPdf);
      if (!pdf) { KC.toast("Aucun PDF importé"); return; }
      const w = window.open("");
      if (w) {
        w.document.write('<title>' + pdf.name + '</title><embed src="' + pdf.dataUrl + '" type="application/pdf" width="100%" height="100%">');
      } else {
        const a = document.createElement("a");
        a.href = pdf.dataUrl;
        a.target = "_blank";
        a.click();
      }
      return;
    }
    const att = e.target.closest("[data-att]");
    if (att) {
      const a = D.appointments.find((x) => x.id == att.dataset.id);
      if (a) a.attendance = att.dataset.att;
      renderAgenda();
      KC.toast(att.dataset.att === "PRESENT" ? "Marqué présent" : "Marqué absent");
    }
    if (e.target.dataset.postpone) { KC.toast("Report simulé — choisissez une nouvelle date"); }
    if (e.target.dataset.toast) KC.toast(e.target.dataset.toast);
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
    if (e.target.dataset.togglePatient) {
      const p = D.patients.find((x) => x.id == e.target.dataset.togglePatient);
      if (p) p.active = p.active === false;
      renderPatients();
      KC.toast(p && p.active !== false ? "Patient activé" : "Patient désactivé");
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
      unit: document.getElementById("eqUnit").value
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

  ["qDoctorAvail", "filterAvailMonth", "filterAvailSpec", "filterAvailUnit"].forEach((id) => {
    document.getElementById(id).addEventListener(id === "qDoctorAvail" ? "input" : "change", renderSlots);
  });
  document.getElementById("btnCalc").onclick = calculateBilling;
  document.getElementById("btnBillExport").onclick = () => KC.toast("Export de démonstration");
  document.getElementById("btnBillValid").onclick = () => KC.toast(lastCalc ? "Facture validée" : "Calculez d’abord");
  document.getElementById("btnBillSend").onclick = () => {
    if (!lastCalc) { KC.toast("Calculez d’abord"); return; }
    D.invoices.push({
      doctor: lastCalc.doctor,
      period: lastCalc.period,
      worked: lastCalc.worked,
      amount: lastCalc.amount,
      sent: new Date().toLocaleDateString("fr-FR")
    });
    renderBillStats();
    KC.toast("Envoyée à l’administration générale");
  };
  KC.bindSearch("qPatients", "tblPatients");
  document.getElementById("pdfFileInput")?.addEventListener("change", (e) => {
    const file = e.target.files && e.target.files[0];
    const key = e.target.dataset.targetKey;
    if (!file || !key) return;
    if (file.type !== "application/pdf") {
      KC.toast("Veuillez choisir un fichier PDF");
      return;
    }
    if (file.size > 4 * 1024 * 1024) {
      KC.toast("PDF trop volumineux (max 4 Mo)");
      return;
    }
    const reader = new FileReader();
    reader.onload = () => {
      KC.consultPdf.set(key, { name: file.name, dataUrl: reader.result });
      const recId = Number(String(key).replace("record-", ""));
      const rec = D.records.find((r) => r.id === recId);
      if (rec) rec.docs = Math.max(1, (rec.docs || 0));
      renderRecords();
      KC.toast("PDF importé — visible pour le patient");
    };
    reader.onerror = () => KC.toast("Échec de lecture du PDF");
    reader.readAsDataURL(file);
  });
  refresh();
})();
