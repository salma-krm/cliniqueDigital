(function () {
  const D = KC.data;
  const STATUS_FR = { PLANNED: "Planifié", CONFIRMED: "Confirmé", DONE: "Terminé", CANCELLED: "Annulé" };

  function badgeStatus(status) {
    const map = { PLANNED: "b-planned", CONFIRMED: "b-confirmed", DONE: "b-done", CANCELLED: "b-cancelled" };
    return '<span class="badge ' + (map[status] || "") + '">' + (STATUS_FR[status] || status) + "</span>";
  }

  function fillUnitSelects() {
    const opts = D.units.filter((u) => u.active !== false).map((u) => '<option value="' + u.name + '">' + u.name + "</option>").join("");
    ["dashUnit", "filterSpecUnit", "selDocUnit", "selSecUnit", "filterAvailUnit", "stockUnit", "filterApptUnit"].forEach((id) => {
      const el = document.getElementById(id);
      if (!el) return;
      const prev = el.value;
      const keep = el.id === "dashUnit" || el.id === "filterSpecUnit" || el.id === "filterAvailUnit" || el.id === "filterApptUnit";
      const stockFirst = el.id === "stockUnit";
      el.innerHTML = (keep ? '<option value="">Toutes les unités</option>' : "") +
        (stockFirst ? '<option value="">Sélectionner une unité…</option>' : "") + opts;
      if ([...el.options].some((o) => o.value === prev)) el.value = prev;
    });
    document.getElementById("selDocSpec").innerHTML = D.specialities.filter((s) => s.active !== false)
      .map((s) => "<option>" + s.name + "</option>").join("");
    const selDoctor = document.getElementById("selDoctor");
    if (selDoctor) {
      selDoctor.innerHTML = D.doctors.map((d) => "<option>Dr. " + d.lastName + "</option>").join("");
    }
    const selPatient = document.getElementById("selPatient");
    if (selPatient) {
      selPatient.innerHTML = D.patients.filter((p) => p.active !== false).map((p) => "<option>" + p.firstName + " " + p.lastName + "</option>").join("");
    }
    ["filterAvailSpec", "filterApptSpec"].forEach((id) => {
      const specSel = document.getElementById(id);
      if (!specSel) return;
      const specPrev = specSel.value;
      specSel.innerHTML = '<option value="">Toutes les spécialités</option>' +
        D.specialities.filter((s) => s.active !== false).map((s) => "<option>" + s.name + "</option>").join("");
      if ([...specSel.options].some((o) => o.value === specPrev)) specSel.value = specPrev;
    });
  }

  function specUnitBoxes(selected) {
    selected = selected || [];
    document.getElementById("specUnits").innerHTML = D.units.filter((u) => u.active !== false || selected.includes(u.name)).map((u) =>
      '<label><input type="checkbox" name="units" value="' + u.name + '"' +
      (selected.includes(u.name) ? " checked" : "") +
      (u.active === false ? " disabled" : "") + "> " + u.name + "</label>"
    ).join("") || "<p>Créez d’abord une unité.</p>";
  }

  function stats() {
    const unit = document.getElementById("dashUnit").value;
    const docs = unit ? D.doctors.filter((d) => d.unit === unit) : D.doctors;
    const secs = unit ? D.secretaries.filter((s) => s.unit === unit) : D.secretaries;
    const unitsCount = unit ? 1 : D.units.filter((u) => u.active !== false).length;
    const planned = D.appointments.filter((a) => a.status === "PLANNED").length;
    const month = D.appointments.filter((a) => a.status !== "CANCELLED").length;
    const openSlots = D.availabilities.filter((a) => a.status === "AVAILABLE").length;

    const items = [
      ["ic-blue", "Unités actives", unitsCount, '<path d="M3 21h18M5 21V7l7-4 7 4v14"/>'],
      ["ic-tan", "Médecins", docs.length, '<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>'],
      ["ic-green", "Rendez-vous (planifiés)", planned, '<path d="M20 6 9 17l-5-5"/>'],
      ["ic-green", "Rendez-vous (total)", month, '<rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/>'],
      ["ic-blue", "Secrétaires", secs.length, '<path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/>'],
      ["ic-red", "Disponibilités ouvertes", openSlots, '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>']
    ];
    document.getElementById("adminStats").innerHTML = items.map(([c, l, n, svg]) =>
      '<div class="stat"><div class="stat-ic ' + c + '"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">' + svg + "</svg></div>" +
      '<div><div class="l">' + l + '</div><div class="n">' + n + "</div></div></div>"
    ).join("");

    document.getElementById("dashAlert").textContent =
      planned ? planned + " demande(s) de rendez-vous en attente de confirmation." : "Aucune alerte en cours.";
  }

  function renderUnits() {
    const pencil = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4 12.5-12.5z"/></svg>';
    document.querySelector("#tblUnits tbody").innerHTML = D.units.map((u) =>
      "<tr><td>" + u.name + "</td><td>" + (u.city || "") + "</td><td>" + (u.description || "") + "</td>" +
      "<td>" + (u.active !== false ? '<span class="badge b-ok">Active</span>' : '<span class="badge b-off">Désactivée</span>') + "</td>" +
      '<td class="actions-cell">' +
      '<button type="button" class="btn btn-sm btn-ghost" data-edit-unit="' + u.id + '" title="Modifier">' + pencil + " Modifier</button>" +
      '<button class="btn btn-sm ' + (u.active !== false ? "btn-danger" : "btn-primary") + '" data-toggle-unit="' + u.id + '">' +
      (u.active !== false ? "Désactiver" : "Activer") + "</button></td></tr>"
    ).join("");
  }

  function renderSpecs() {
    const filter = document.getElementById("filterSpecUnit").value;
    const list = D.specialities.filter((s) => !filter || (s.units || []).includes(filter));
    document.querySelector("#tblSpecs tbody").innerHTML = list.map((s) =>
      "<tr><td>" + s.name + "</td><td><div class=\"chips\">" +
      (s.units || []).map((u) => '<span class="chip">' + u + "</span>").join("") + "</div></td>" +
      "<td>" + (s.active !== false ? '<span class="badge b-ok">Active</span>' : '<span class="badge b-off">Désactivée</span>') + "</td>" +
      '<td class="actions-cell">' +
      '<button class="btn btn-sm btn-ghost" data-edit-spec="' + s.id + '">Modifier</button>' +
      '<button class="btn btn-sm ' + (s.active !== false ? "btn-danger" : "btn-primary") + '" data-toggle-spec="' + s.id + '">' +
      (s.active !== false ? "Désactiver" : "Activer") + "</button></td></tr>"
    ).join("") || '<tr><td colspan="4" class="empty">Aucune spécialité</td></tr>';
  }

  function renderDoctors() {
    const pencil = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4 12.5-12.5z"/></svg>';
    document.querySelector("#tblDoctors tbody").innerHTML = D.doctors.map((d) =>
      "<tr><td>Dr. " + d.firstName + " " + d.lastName + "</td><td>" + d.email + "</td><td>" + (d.phone || "") + "</td><td>" + d.speciality + "</td><td>" + d.unit + "</td>" +
      "<td>" + (d.active !== false ? '<span class="badge b-ok">Actif</span>' : '<span class="badge b-off">Désactivé</span>') + "</td>" +
      '<td class="actions-cell">' +
      '<button type="button" class="btn btn-sm btn-ghost" data-edit-doctor="' + d.id + '" title="Modifier">' + pencil + " Modifier</button>" +
      '<button class="btn btn-sm ' + (d.active !== false ? "btn-danger" : "btn-primary") + '" data-toggle-doctor="' + d.id + '">' +
      (d.active !== false ? "Désactiver" : "Activer") + "</button></td></tr>"
    ).join("");
  }

  function renderSecs() {
    const pencil = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4 12.5-12.5z"/></svg>';
    document.querySelector("#tblSec tbody").innerHTML = D.secretaries.map((s) =>
      "<tr><td>" + s.firstName + " " + s.lastName + "</td><td>" + s.email + "</td><td>" + (s.phone || "") + "</td><td>" + s.unit + "</td>" +
      "<td>" + (s.active !== false ? '<span class="badge b-ok">Actif</span>' : '<span class="badge b-off">Désactivé</span>') + "</td>" +
      '<td class="actions-cell">' +
      '<button type="button" class="btn btn-sm btn-ghost" data-edit-sec="' + s.id + '" title="Modifier">' + pencil + " Modifier</button>" +
      '<button class="btn btn-sm ' + (s.active !== false ? "btn-danger" : "btn-primary") + '" data-toggle-sec="' + s.id + '">' +
      (s.active !== false ? "Désactiver" : "Activer") + "</button></td></tr>"
    ).join("");
  }

  function renderPatients() {
    const pencil = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4 12.5-12.5z"/></svg>';
    document.querySelector("#tblPatients tbody").innerHTML = D.patients.map((p) =>
      "<tr><td>" + p.firstName + " " + p.lastName + "</td><td>" + p.email + "</td><td>" + p.cin + "</td><td>" + p.phone + "</td><td>" + p.blood + "</td>" +
      "<td>" + (p.active !== false ? '<span class="badge b-ok">Actif</span>' : '<span class="badge b-off">Désactivé</span>') + "</td>" +
      '<td class="actions-cell">' +
      '<button type="button" class="btn btn-sm btn-ghost" data-edit-patient="' + p.id + '" title="Modifier">' + pencil + " Modifier</button>" +
      '<button class="btn btn-sm ' + (p.active !== false ? "btn-danger" : "btn-primary") + '" data-toggle-patient="' + p.id + '">' +
      (p.active !== false ? "Désactiver" : "Activer") + "</button></td></tr>"
    ).join("");
  }

  function apptDoctor(a) {
    return D.doctors.find((d) => a.doctor.includes(d.lastName)) || null;
  }

  function apptSpeciality(a) {
    if (a.speciality) return a.speciality;
    const doc = apptDoctor(a);
    return doc ? doc.speciality : "—";
  }

  function renderAppts() {
    const q = (document.getElementById("qAppts")?.value || "").trim().toLowerCase();
    const spec = document.getElementById("filterApptSpec")?.value || "";
    const status = document.getElementById("filterApptStatus")?.value || "";
    const unit = document.getElementById("filterApptUnit")?.value || "";
    const list = D.appointments.filter((a) => {
      const doc = apptDoctor(a);
      const speciality = apptSpeciality(a);
      if (spec && speciality !== spec) return false;
      if (status && a.status !== status) return false;
      if (unit && (!doc || doc.unit !== unit)) return false;
      if (q) {
        const hay = [a.patient, a.doctor, speciality, a.date, a.time, STATUS_FR[a.status] || a.status].join(" ").toLowerCase();
        if (!hay.includes(q)) return false;
      }
      return true;
    });
    document.querySelector("#tblAppts tbody").innerHTML = list.map((a) =>
      "<tr><td>" + a.patient + "</td><td>" + a.doctor + "</td><td>" + apptSpeciality(a) + "</td><td>" + a.date + "</td><td>" + a.time + "</td>" +
      "<td>" + badgeStatus(a.status) + "</td>" +
      '<td class="actions-cell">' + (a.status !== "CANCELLED" && a.status !== "DONE"
        ? '<button class="btn btn-sm btn-danger" data-cancel="' + a.id + '">Annuler</button>' : "") + "</td></tr>"
    ).join("") || '<tr><td colspan="7" class="empty">Aucun rendez-vous</td></tr>';
  }

  function findDoctor(slot) {
    return D.doctors.find((d) => slot.doctor.includes(d.lastName)) || null;
  }

  const DAY_INDEX = { Dimanche: 0, Lundi: 1, Mardi: 2, Mercredi: 3, Jeudi: 4, Vendredi: 5, Samedi: 6 };
  const DAY_NAMES = ["Dimanche", "Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi", "Samedi"];

  function pad(n) {
    return String(n).padStart(2, "0");
  }

  function datesForWeekday(dayName, yearMonth) {
    if (!yearMonth || DAY_INDEX[dayName] == null) return [];
    const [y, m] = yearMonth.split("-").map(Number);
    const want = DAY_INDEX[dayName];
    const dates = [];
    const d = new Date(y, m - 1, 1);
    while (d.getMonth() === m - 1) {
      if (d.getDay() === want) {
        dates.push(y + "-" + pad(m) + "-" + pad(d.getDate()));
      }
      d.setDate(d.getDate() + 1);
    }
    return dates;
  }

  function formatDateFr(iso) {
    const [y, m, d] = iso.split("-");
    const dt = new Date(Number(y), Number(m) - 1, Number(d));
    return DAY_NAMES[dt.getDay()] + " " + d + "/" + m + "/" + y;
  }

  function renderSlots() {
    const q = (document.getElementById("qDoctorAvail").value || "").trim().toLowerCase();
    const dateFilter = document.getElementById("filterAvailDate").value;
    const spec = document.getElementById("filterAvailSpec").value;
    const unit = document.getElementById("filterAvailUnit").value;
    const list = D.availabilities.filter((s) => {
      const doc = findDoctor(s);
      const fullName = ((doc ? "Dr. " + doc.firstName + " " + doc.lastName : s.doctor) + " " + s.doctor).toLowerCase();
      if (q && !fullName.includes(q)) return false;
      if (dateFilter && s.month && s.month !== dateFilter.slice(0, 7)) return false;
      if (dateFilter) {
        const wantDay = DAY_NAMES[new Date(dateFilter + "T12:00:00").getDay()];
        if (s.day !== wantDay) return false;
      }
      if (spec && (!doc || doc.speciality !== spec)) return false;
      if (unit && (!doc || doc.unit !== unit)) return false;
      return true;
    });

    const rows = [];
    list.forEach((s) => {
      const doc = findDoctor(s);
      const name = doc ? "Dr. " + doc.firstName + " " + doc.lastName : s.doctor;
      let dates = datesForWeekday(s.day, s.month);
      if (dateFilter) dates = dates.filter((iso) => iso === dateFilter);
      if (!dates.length) {
        if (dateFilter) return;
        rows.push({
          name,
          speciality: doc ? doc.speciality : "—",
          unit: doc ? doc.unit : "—",
          dateIso: s.month || "",
          dateLabel: s.day + (s.month ? " (" + s.month + ")" : ""),
          start: s.start,
          end: s.end,
          status: s.status
        });
        return;
      }
      dates.forEach((iso) => {
        rows.push({
          name,
          speciality: doc ? doc.speciality : "—",
          unit: doc ? doc.unit : "—",
          dateIso: iso,
          dateLabel: formatDateFr(iso),
          start: s.start,
          end: s.end,
          status: s.status
        });
      });
    });
    rows.sort((a, b) => (a.dateIso || "").localeCompare(b.dateIso || "") || a.name.localeCompare(b.name) || a.start.localeCompare(b.start));

    document.querySelector("#tblAvail tbody").innerHTML = rows.map((r) =>
      "<tr>" +
      "<td>" + r.name + "</td>" +
      "<td>" + r.speciality + "</td>" +
      "<td>" + r.unit + "</td>" +
      "<td>" + r.dateLabel + "</td>" +
      "<td>" + r.start + "</td>" +
      "<td>" + r.end + "</td>" +
      "<td>" + (r.status === "AVAILABLE"
        ? '<span class="badge b-ok">Disponible</span>'
        : '<span class="badge b-off">Indisponible</span>') + "</td>" +
      "</tr>"
    ).join("") || '<tr><td colspan="7" class="empty">Aucune disponibilité pour ces critères</td></tr>';
  }

  function remainingQty(c) {
    const base = Number(c.baseQty) || 0;
    const consumed = Number(c.consumed) || 0;
    return Math.max(0, base - consumed);
  }

  const EDIT_ICON = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L7 19l-4 1 1-4 12.5-12.5z"/></svg>';

  function syncConsRemaining() {
    const base = Number(document.getElementById("consBaseQty").value) || 0;
    const consumed = Number(document.getElementById("consConsumed").value) || 0;
    document.getElementById("consRemaining").value = Math.max(0, base - consumed);
  }

  function openConsumableModal(c) {
    document.getElementById("consModalTitle").textContent = c ? "Modifier le produit" : "Ajouter un produit";
    document.getElementById("consId").value = c ? c.id : "";
    document.getElementById("consRef").value = c ? (c.ref || "") : "";
    document.getElementById("consName").value = c ? (c.name || "") : "";
    document.getElementById("consBaseQty").value = c ? (c.baseQty ?? c.qty ?? 0) : 0;
    document.getElementById("consConsumed").value = c ? (c.consumed ?? 0) : 0;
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
    const stockUnit = document.getElementById("stockUnit").value;
    sel.innerHTML = D.units.filter((u) => u.active !== false).map((u) => '<option value="' + u.name + '">' + u.name + "</option>").join("");
    document.getElementById("eqModalTitle").textContent = eq ? "Modifier le matériel" : "Ajouter un matériel";
    document.getElementById("eqId").value = eq ? eq.id : "";
    document.getElementById("eqRef").value = eq ? (eq.ref || "") : "";
    document.getElementById("eqName").value = eq ? (eq.name || "") : "";
    document.getElementById("eqQty").value = eq ? (eq.qty ?? 0) : 1;
    document.getElementById("eqMaintenance").value = eq ? (eq.maintenance ?? 0) : 0;
    syncEqService();
    const preferred = eq ? eq.unit : stockUnit;
    if (preferred && [...sel.options].some((o) => o.value === preferred)) sel.value = preferred;
    document.getElementById("modalEquipment").classList.add("open");
  }

  function renderStocks() {
    const unit = document.getElementById("stockUnit").value;
    const content = document.getElementById("stockContent");
    const hint = document.getElementById("stockHint");
    if (!unit) {
      content.hidden = true;
      hint.textContent = "Sélectionnez une unité pour gérer son stock.";
      return;
    }
    content.hidden = false;
    hint.textContent = "Stock de : " + unit;

    const consumables = D.consumables.filter((c) => c.unit === unit);
    document.getElementById("tblConsumables").innerHTML = consumables.map((c) => {
      const rest = remainingQty(c);
      return "<tr><td><strong>" + c.ref + "</strong></td><td><strong>" + c.name + '</strong></td><td class="qty">' + (c.baseQty ?? c.qty ?? 0) +
        '</td><td class="qty">' + (c.consumed ?? 0) +
        '</td><td class="qty' + (rest <= 20 ? " warn" : "") + '">' + rest +
        '</td><td class="actions-cell"><button type="button" class="btn-icon" data-edit-cons="' + c.id + '" title="Modifier">' + EDIT_ICON + "</button></td></tr>";
    }).join("") || '<tr><td colspan="6" class="empty">Aucun consommable pour cette unité</td></tr>';

    const eqs = D.equipment.filter((e) => e.unit === unit);
    document.getElementById("tblEquipment").innerHTML = eqs.map((e) =>
      "<tr><td><strong>" + e.ref + "</strong></td><td><strong>" + e.name + "</strong>" +
      '</td><td class="qty">' + e.qty + '</td><td class="qty">' + e.inService +
      '</td><td class="qty warn">' + e.maintenance + "</td><td>" + e.unit +
      '</td><td class="actions-cell"><button type="button" class="btn-icon" data-edit-eq="' + e.id + '" title="Modifier">' + EDIT_ICON + "</button></td></tr>"
    ).join("") || '<tr><td colspan="7" class="empty">Aucun matériel affecté à cette unité</td></tr>';
  }

  function refresh() {
    fillUnitSelects();
    stats();
    renderUnits();
    renderSpecs();
    renderDoctors();
    renderSecs();
    renderPatients();
    renderAppts();
    renderSlots();
    renderStocks();
  }

  function unitName(site, city) {
    return "Unité " + site.trim() + " - " + city.trim();
  }

  function renameUnitRefs(oldName, newName) {
    if (!oldName || oldName === newName) return;
    D.doctors.forEach((d) => { if (d.unit === oldName) d.unit = newName; });
    D.secretaries.forEach((s) => { if (s.unit === oldName) s.unit = newName; });
    (D.equipment || []).forEach((eq) => { if (eq.unit === oldName) eq.unit = newName; });
    (D.consumables || []).forEach((c) => { if (c.unit === oldName) c.unit = newName; });
    D.specialities.forEach((s) => {
      s.units = (s.units || []).map((n) => n === oldName ? newName : n);
    });
  }

  function openUnitModal(unit) {
    document.getElementById("unitModalTitle").textContent = unit ? "Modifier l'unité" : "Nouvelle unité médicale";
    document.getElementById("unitId").value = unit ? unit.id : "";
    document.getElementById("unitSite").value = unit ? (unit.site || "") : "";
    document.getElementById("unitCity").value = unit ? (unit.city || "") : "";
    document.getElementById("unitDesc").value = unit ? (unit.description || "") : "";
    document.getElementById("modalUnit").classList.add("open");
  }

  function genTempPassword() {
    const chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789@#$";
    let out = "";
    for (let i = 0; i < 10; i++) out += chars[Math.floor(Math.random() * chars.length)];
    return out;
  }

  function openDoctorModal(doc) {
    document.getElementById("doctorModalTitle").textContent = doc ? "Modifier le médecin" : "Nouveau médecin";
    document.getElementById("doctorId").value = doc ? doc.id : "";
    document.getElementById("docFirstName").value = doc ? doc.firstName : "";
    document.getElementById("docLastName").value = doc ? doc.lastName : "";
    document.getElementById("docEmail").value = doc ? doc.email : "";
    document.getElementById("docPhone").value = doc ? (doc.phone || "") : "";
    document.getElementById("docPassword").value = doc ? (doc.password || "") : genTempPassword();
    fillUnitSelects();
    if (doc) {
      document.getElementById("selDocSpec").value = doc.speciality;
      document.getElementById("selDocUnit").value = doc.unit;
    }
    document.getElementById("modalDoctor").classList.add("open");
  }

  function openSecModal(sec) {
    document.getElementById("secModalTitle").textContent = sec ? "Modifier la secrétaire" : "Nouvelle secrétaire";
    document.getElementById("secId").value = sec ? sec.id : "";
    document.getElementById("secFirstName").value = sec ? sec.firstName : "";
    document.getElementById("secLastName").value = sec ? sec.lastName : "";
    document.getElementById("secEmail").value = sec ? sec.email : "";
    document.getElementById("secPhone").value = sec ? (sec.phone || "") : "";
    document.getElementById("secPassword").value = sec ? (sec.password || "") : genTempPassword();
    fillUnitSelects();
    if (sec) document.getElementById("selSecUnit").value = sec.unit;
    document.getElementById("modalSec").classList.add("open");
  }

  function openPatientModal(pat) {
    document.getElementById("patientModalTitle").textContent = pat ? "Modifier le patient" : "Nouveau patient";
    document.getElementById("patientId").value = pat ? pat.id : "";
    document.getElementById("patFirstName").value = pat ? pat.firstName : "";
    document.getElementById("patLastName").value = pat ? pat.lastName : "";
    document.getElementById("patEmail").value = pat ? pat.email : "";
    document.getElementById("patCin").value = pat ? pat.cin : "";
    document.getElementById("patPhone").value = pat ? (pat.phone || "") : "";
    document.getElementById("patBlood").value = pat ? (pat.blood || "O+") : "O+";
    document.getElementById("patPassword").value = pat ? (pat.password || "") : genTempPassword();
    document.getElementById("modalPatient").classList.add("open");
  }

  function openSpecModal(spec) {
    document.getElementById("specModalTitle").textContent = spec ? "Modifier la spécialité" : "Nouvelle spécialité";
    document.getElementById("specId").value = spec ? spec.id : "";
    document.getElementById("specName").value = spec ? spec.name : "";
    specUnitBoxes(spec ? spec.units : []);
    document.getElementById("modalSpec").classList.add("open");
  }

  const btnNewUnit = document.getElementById("btnNewUnit");
  if (btnNewUnit) btnNewUnit.onclick = () => openUnitModal(null);
  const btnNewDoctor = document.getElementById("btnNewDoctor");
  if (btnNewDoctor) btnNewDoctor.onclick = () => openDoctorModal(null);
  const btnNewSec = document.getElementById("btnNewSec");
  if (btnNewSec) btnNewSec.onclick = () => openSecModal(null);
  const btnNewPatient = document.getElementById("btnNewPatient");
  if (btnNewPatient) btnNewPatient.onclick = () => openPatientModal(null);
  const btnGenDocPass = document.getElementById("btnGenDocPass");
  if (btnGenDocPass) btnGenDocPass.onclick = () => {
    document.getElementById("docPassword").value = genTempPassword();
  };
  const btnGenSecPass = document.getElementById("btnGenSecPass");
  if (btnGenSecPass) btnGenSecPass.onclick = () => {
    document.getElementById("secPassword").value = genTempPassword();
  };
  const btnGenPatPass = document.getElementById("btnGenPatPass");
  if (btnGenPatPass) btnGenPatPass.onclick = () => {
    document.getElementById("patPassword").value = genTempPassword();
  };
  document.getElementById("btnNewSpec").onclick = () => openSpecModal(null);

  document.getElementById("formSpec").onsubmit = (e) => {
    e.preventDefault();
    const name = document.getElementById("specName").value.trim();
    const units = [...document.querySelectorAll('#specUnits input[name="units"]:checked')].map((c) => c.value);
    if (!units.length) { KC.toast("Choisissez au moins une unité"); return; }
    const id = document.getElementById("specId").value;
    if (id) {
      const s = D.specialities.find((x) => x.id == id);
      if (s) { s.name = name; s.units = units; }
      KC.toast("Spécialité modifiée");
    } else {
      D.specialities.push({ id: KC.nextId(D.specialities), name, units, active: true });
      KC.toast("Spécialité créée");
    }
    e.target.closest(".modal-bg").classList.remove("open");
    refresh();
  };

  document.getElementById("formUnit").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    const name = unitName(f.site, f.city);
    if (f.id) {
      const u = D.units.find((x) => x.id == f.id);
      if (u) {
        const oldName = u.name;
        u.site = f.site.trim();
        u.city = f.city.trim();
        u.description = f.description;
        u.name = name;
        renameUnitRefs(oldName, name);
      }
      KC.toast("Unité modifiée");
    } else {
      D.units.push({
        id: KC.nextId(D.units),
        site: f.site.trim(),
        city: f.city.trim(),
        name,
        description: f.description,
        active: true
      });
      KC.toast("Unité créée");
    }
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    refresh();
  };
  document.getElementById("formDoctor").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    if (f.id) {
      const d = D.doctors.find((x) => x.id == f.id);
      if (d) {
        d.firstName = f.firstName.trim();
        d.lastName = f.lastName.trim();
        d.email = f.email.trim();
        d.phone = f.phone.trim();
        d.password = f.password.trim();
        d.speciality = f.speciality;
        d.unit = f.unit;
      }
      KC.toast("Médecin modifié");
    } else {
      D.doctors.push({
        id: KC.nextId(D.doctors),
        firstName: f.firstName.trim(),
        lastName: f.lastName.trim(),
        email: f.email.trim(),
        phone: f.phone.trim(),
        password: f.password.trim(),
        speciality: f.speciality,
        unit: f.unit,
        active: true,
        mustChangePassword: true
      });
      KC.toast("Médecin créé — mot de passe temporaire prêt");
    }
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    refresh();
  };
  document.getElementById("formSec").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    if (f.id) {
      const s = D.secretaries.find((x) => x.id == f.id);
      if (s) {
        s.firstName = f.firstName.trim();
        s.lastName = f.lastName.trim();
        s.email = f.email.trim();
        s.phone = f.phone.trim();
        s.password = f.password.trim();
        s.unit = f.unit;
      }
      KC.toast("Secrétaire modifiée");
    } else {
      D.secretaries.push({
        id: KC.nextId(D.secretaries),
        firstName: f.firstName.trim(),
        lastName: f.lastName.trim(),
        email: f.email.trim(),
        phone: f.phone.trim(),
        password: f.password.trim(),
        unit: f.unit,
        active: true,
        mustChangePassword: true
      });
      KC.toast("Secrétaire créée — mot de passe temporaire prêt");
    }
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    refresh();
  };
  document.getElementById("formPatient").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    if (f.id) {
      const p = D.patients.find((x) => x.id == f.id);
      if (p) {
        const oldName = p.firstName + " " + p.lastName;
        const newName = f.firstName.trim() + " " + f.lastName.trim();
        p.firstName = f.firstName.trim();
        p.lastName = f.lastName.trim();
        p.email = f.email.trim();
        p.cin = f.cin.trim();
        p.phone = (f.phone || "").trim();
        p.blood = f.blood;
        p.password = f.password.trim();
        if (oldName !== newName) {
          D.appointments.forEach((a) => { if (a.patient === oldName) a.patient = newName; });
          (D.records || []).forEach((r) => { if (r.patient === oldName) r.patient = newName; });
          (D.notes || []).forEach((n) => { if (n.patient === oldName) n.patient = newName; });
        }
      }
      KC.toast("Patient modifié");
    } else {
      D.patients.push({
        id: KC.nextId(D.patients),
        firstName: f.firstName.trim(),
        lastName: f.lastName.trim(),
        email: f.email.trim(),
        cin: f.cin.trim(),
        phone: (f.phone || "").trim(),
        blood: f.blood,
        password: f.password.trim(),
        active: true,
        mustChangePassword: true
      });
      KC.toast("Patient créé — mot de passe temporaire prêt");
    }
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    refresh();
  };

  document.body.addEventListener("click", (e) => {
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
    const t = e.target.closest("[data-toggle-unit],[data-edit-unit],[data-edit-spec],[data-toggle-spec],[data-edit-doctor],[data-toggle-doctor],[data-edit-sec],[data-toggle-sec],[data-edit-patient],[data-toggle-patient],[data-cancel]");
    if (!t) return;
    if (t.dataset.editUnit) {
      openUnitModal(D.units.find((x) => x.id == t.dataset.editUnit));
    }
    if (t.dataset.toggleUnit) {
      const u = D.units.find((x) => x.id == t.dataset.toggleUnit);
      if (u) u.active = u.active === false;
      refresh(); KC.toast(u && u.active !== false ? "Unité activée" : "Unité désactivée");
    }
    if (t.dataset.editSpec) {
      openSpecModal(D.specialities.find((x) => x.id == t.dataset.editSpec));
    }
    if (t.dataset.toggleSpec) {
      const s = D.specialities.find((x) => x.id == t.dataset.toggleSpec);
      if (s) s.active = s.active === false;
      refresh(); KC.toast(s && s.active !== false ? "Spécialité activée" : "Spécialité désactivée");
    }
    if (t.dataset.editDoctor) {
      openDoctorModal(D.doctors.find((x) => x.id == t.dataset.editDoctor));
    }
    if (t.dataset.toggleDoctor) {
      const d = D.doctors.find((x) => x.id == t.dataset.toggleDoctor);
      if (d) d.active = d.active === false;
      refresh(); KC.toast(d && d.active !== false ? "Médecin activé" : "Médecin désactivé");
    }
    if (t.dataset.editSec) {
      openSecModal(D.secretaries.find((x) => x.id == t.dataset.editSec));
    }
    if (t.dataset.toggleSec) {
      const s = D.secretaries.find((x) => x.id == t.dataset.toggleSec);
      if (s) s.active = s.active === false;
      refresh(); KC.toast(s && s.active !== false ? "Secrétaire activée" : "Secrétaire désactivée");
    }
    if (t.dataset.editPatient) {
      openPatientModal(D.patients.find((x) => x.id == t.dataset.editPatient));
    }
    if (t.dataset.togglePatient) {
      const p = D.patients.find((x) => x.id == t.dataset.togglePatient);
      if (p) p.active = p.active === false;
      refresh(); KC.toast(p && p.active !== false ? "Patient activé" : "Patient désactivé");
    }
    if (t.dataset.cancel) {
      const a = D.appointments.find((x) => x.id == t.dataset.cancel);
      if (a) a.status = "CANCELLED";
      refresh(); KC.toast("Rendez-vous annulé");
    }
  });

  document.getElementById("consBaseQty").addEventListener("input", syncConsRemaining);
  document.getElementById("consConsumed").addEventListener("input", syncConsRemaining);

  document.getElementById("formConsumable").onsubmit = (e) => {
    e.preventDefault();
    const id = document.getElementById("consId").value;
    const unit = document.getElementById("stockUnit").value;
    const baseQty = Math.max(0, Number(document.getElementById("consBaseQty").value) || 0);
    let consumed = Math.max(0, Number(document.getElementById("consConsumed").value) || 0);
    if (consumed > baseQty) consumed = baseQty;
    const payload = {
      ref: document.getElementById("consRef").value.trim(),
      name: document.getElementById("consName").value.trim(),
      baseQty,
      consumed
    };
    if (id) {
      const c = D.consumables.find((x) => x.id == id);
      if (!c) return;
      Object.assign(c, payload);
      delete c.qty;
      KC.toast("Produit mis à jour");
    } else {
      if (!unit) {
        KC.toast("Sélectionnez d’abord une unité");
        return;
      }
      D.consumables.push({
        id: KC.nextId(D.consumables),
        category: "Consommable",
        unit,
        ...payload
      });
      KC.toast("Produit ajouté");
    }
    document.getElementById("modalConsumable").classList.remove("open");
    renderStocks();
  };

  document.getElementById("btnAddConsumable").onclick = () => {
    if (!document.getElementById("stockUnit").value) {
      KC.toast("Sélectionnez d’abord une unité");
      return;
    }
    openConsumableModal(null);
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

  document.getElementById("filterSpecUnit").addEventListener("change", renderSpecs);
  ["qDoctorAvail", "filterAvailDate", "filterAvailSpec", "filterAvailUnit"].forEach((id) => {
    document.getElementById(id).addEventListener(id === "qDoctorAvail" ? "input" : "change", renderSlots);
  });
  ["qAppts", "filterApptSpec", "filterApptStatus", "filterApptUnit"].forEach((id) => {
    document.getElementById(id).addEventListener(id === "qAppts" ? "input" : "change", renderAppts);
  });
  document.getElementById("dashUnit").addEventListener("change", stats);
  document.getElementById("stockUnit").addEventListener("change", renderStocks);
  document.querySelectorAll("#stocks [data-stock]").forEach((b) => {
    b.addEventListener("click", () => {
      document.querySelectorAll("#stocks [data-stock]").forEach((x) => x.classList.toggle("active", x === b));
      document.getElementById("paneConsumables").classList.toggle("active", b.dataset.stock === "consumables");
      document.getElementById("paneEquipment").classList.toggle("active", b.dataset.stock === "equipment");
    });
  });
  document.getElementById("btnRefresh").onclick = () => { refresh(); KC.toast("Tableau actualisé"); };
  document.getElementById("btnExport").onclick = () => KC.toast("Export de démonstration");
  KC.bindSearch("qDoctors", "tblDoctors");
  KC.bindSearch("qSec", "tblSec");
  KC.bindSearch("qPatients", "tblPatients");

  refresh();
})();
