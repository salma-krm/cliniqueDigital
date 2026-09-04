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
  function canRecordAttendance(appointment) {
    return new Date(appointment.date + "T" + appointment.time + ":00").getTime() <= Date.now();
  }
  function createMedicalRecord(appointment) {
    const existing = D.records.find((record) =>
      record.appointmentId === appointment.id ||
      (record.patient === appointment.patient && record.doctor === appointment.doctor && record.date === appointment.date && record.time === appointment.time)
    );
    if (existing) {
      existing.appointmentId = appointment.id;
      KC.saveRecords();
      return;
    }
    const patient = D.patients.find((item) => item.firstName + " " + item.lastName === appointment.patient);
    const doctor = doctorOf(appointment.doctor);
    D.records.push({
      id: KC.nextId(D.records),
      appointmentId: appointment.id,
      patient: appointment.patient,
      cin: patient ? patient.cin : "—",
      doctor: appointment.doctor,
      speciality: doctor ? doctor.speciality : "—",
      date: appointment.date,
      time: appointment.time,
      docs: 0,
      acts: 0
    });
    KC.saveRecords();
  }
  function dateFromIso(value) {
    const [year, month, day] = value.split("-").map(Number);
    return new Date(year, month - 1, day);
  }
  function availableTimes(appointment, dateValue) {
    const date = dateFromIso(dateValue);
    const day = DAYS[date.getDay()];
    const times = D.availabilities
      .filter((slot) => slot.doctor === appointment.doctor && slot.day === day && slot.month === dateValue.slice(0, 7) && slot.status === "AVAILABLE")
      .flatMap((slot) => {
        const [startHour, startMinute] = slot.start.split(":").map(Number);
        const [endHour, endMinute] = slot.end.split(":").map(Number);
        const slots = [];
        for (let minutes = startHour * 60 + startMinute; minutes < endHour * 60 + endMinute; minutes += 30) {
          slots.push(String(Math.floor(minutes / 60)).padStart(2, "0") + ":" + String(minutes % 60).padStart(2, "0"));
        }
        return slots;
      });
    const booked = new Set(D.appointments
      .filter((item) => item.id !== appointment.id && item.doctor === appointment.doctor && item.date === dateValue && item.status !== "CANCELLED")
      .map((item) => item.time));
    return [...new Set(times)].filter((time) => !booked.has(time)).sort();
  }
  function nextAvailableDate(appointment) {
    const date = dateFromIso(appointment.date);
    for (let offset = 1; offset < 180; offset += 1) {
      const candidate = new Date(date);
      candidate.setDate(candidate.getDate() + offset);
      if (availableTimes(appointment, iso(candidate)).length) return iso(candidate);
    }
    return appointment.date;
  }
  function populateRescheduleTimes() {
    const form = document.getElementById("formReschedule");
    const appointment = D.appointments.find((a) => a.id === Number(form.elements.appointmentId.value));
    const time = form.elements.time;
    const slots = document.getElementById("rescheduleSlots");
    const hint = document.getElementById("rescheduleHint");
    const confirm = document.getElementById("confirmReschedule");
    if (!appointment || !form.elements.date.value) return;
    const times = availableTimes(appointment, form.elements.date.value);
    time.value = "";
    confirm.disabled = true;
    slots.innerHTML = times.length
      ? times.map((value) => '<button type="button" class="reschedule-slot" data-reschedule-time="' + value + '">' + value + "</button>").join("")
      : "<span>Aucun créneau disponible</span>";
    hint.textContent = times.length
      ? times.length + " créneau(x) disponible(s) pour " + appointment.doctor + "."
      : "Aucun créneau disponible pour ce médecin à cette date.";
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
    document.getElementById("filterAvailUnit").innerHTML = '<option value="">Toutes les unités</option>' +
      D.units.filter((u) => u.active !== false).map((u) => '<option value="' + u.name + '">' + u.name + "</option>").join("");
    document.getElementById("stockUnit").innerHTML = D.units
      .filter((u) => u.active !== false)
      .map((u) => '<option value="' + u.name + '">' + u.name + "</option>").join("");
    fillAvailabilitySpecialities();
  }

  function fillAvailabilitySpecialities() {
    const unit = document.getElementById("filterAvailUnit").value;
    const select = document.getElementById("filterAvailSpec");
    const selected = select.value;
    const specialities = D.specialities.filter((speciality) =>
      speciality.active !== false && (!unit || speciality.units.includes(unit))
    );
    select.innerHTML = '<option value="">Toutes les spécialités</option>' +
      specialities.map((speciality) => '<option value="' + speciality.name + '">' + speciality.name + "</option>").join("");
    if (specialities.some((speciality) => speciality.name === selected)) select.value = selected;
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
    document.getElementById("calDate").value = iso(cursor);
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
      const attendanceLocked = !canRecordAttendance(a);
      const attendanceHint = attendanceLocked ? ' title="Disponible à l’heure du rendez-vous" disabled' : "";
      return '<div class="rdv-card"><div class="rdv-time">' + a.time + '</div><div class="grow">' +
        '<div class="who">' + a.patient + " " + attendBadge(a) + "</div>" +
        '<div class="meta">' + (doc ? doc.speciality + " · Dr. " + doc.firstName + " " + doc.lastName : a.doctor) + "</div></div>" +
        '<div class="rdv-actions">' +
        '<button class="btn-outline" data-att="PRESENT" data-id="' + a.id + '"' + attendanceHint + '>Présent</button>' +
        '<button class="btn-outline" data-att="ABSENT" data-id="' + a.id + '"' + attendanceHint + '>Absent</button>' +
        '<button class="btn-outline" data-reschedule="' + a.id + '">Reporter</button></div></div>';
    }).join("") || '<p class="empty">Aucun rendez-vous pour cette date</p>';
  }

  function renderRecords() {
    const q = (document.getElementById("qRecord").value || "").toLowerCase();
    const doc = document.getElementById("recDoctor").value;
    const spec = document.getElementById("recSpec").value;
    const list = D.records.filter((r) => {
      const hay = (r.patient + " " + r.cin).toLowerCase();
      if (q && !hay.includes(q)) return false;
      if (doc && r.doctor !== doc) return false;
      if (spec && r.speciality !== spec) return false;
      return true;
    });
    document.getElementById("recCount").textContent = list.length + " consultation(s)";
    const groups = list.reduce((all, record) => {
      const key = record.patient + "-" + record.cin;
      if (!all[key]) all[key] = { patient: record.patient, cin: record.cin, records: [] };
      all[key].records.push(record);
      return all;
    }, {});
    document.getElementById("recList").innerHTML = Object.values(groups).map((group) => {
      const consultations = group.records.map((r) => {
        const pdfKey = "record-" + r.id;
        const pdf = KC.consultPdf.get(pdfKey);
        return '<div class="rec-card"><div class="grow"><div class="who" style="color:var(--navy)">' + r.doctor +
          (r.cancelled ? ' <span class="badge b-off">Annulée</span>' : "") +
          (pdf ? ' <span class="badge b-ok">Document importé</span>' : ' <span class="badge b-check">Document manquant</span>') +
          "</div>" +
          '<div class="meta">' + r.speciality + " — " + r.date + " — " + r.time + "</div>" +
          '<div class="meta">' + (pdf ? pdf.name + " · importé par la secrétaire" : "Aucun document de consultation rattaché") +
          " — " + r.acts + " acte(s)</div></div>" +
          '<div class="rec-actions">' +
          '<button type="button" class="btn-outline" data-import-pdf="' + pdfKey + '">Importer un document</button>' +
          (pdf
            ? '<button type="button" class="btn-outline" data-view-import-pdf="' + pdfKey + '">Voir le document</button>'
            : "") +
          "</div></div>";
      }).join("");
      return '<section class="patient-record-group"><header class="patient-record-head"><div><span>Dossier patient</span><h3>' + group.patient +
        '</h3><p>CIN ' + group.cin + '</p></div><strong>' + group.records.length + " consultation(s)</strong></header>" +
        '<div class="patient-record-list">' + consultations + "</div></section>";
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
      return "<tr><td><strong>" + (doc ? "Dr. " + doc.firstName + " " + doc.lastName : s.doctor) + "</strong></td>" +
        "<td>" + (doc ? doc.speciality : "—") + "</td>" +
        "<td>" + (doc ? doc.unit : "—") + "</td>" +
        "<td>" + s.day + "</td>" +
        '<td><span class="availability-hours">' + s.start + " - " + s.end + "</span></td>" +
        "<td>" + (s.month ? (monthLabel[s.month] || s.month) : "—") + "</td>" +
        "<td>" + (s.status === "AVAILABLE" ? '<span class="badge b-ok">Disponible</span>' : '<span class="badge b-off">Indisponible</span>') + "</td>" +
        '<td class="actions-cell"><button type="button" class="btn-outline" data-edit-avail="' + s.id + '">Modifier</button><button type="button" class="btn-outline btn-danger" data-delete-avail="' + s.id + '">Supprimer</button></td></tr>';
    }).join("") || '<tr><td colspan="8" class="empty">Aucune disponibilité pour ces critères</td></tr>';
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

  function exportBilling() {
    if (!lastCalc) {
      KC.toast("Calculez d’abord la facture");
      return;
    }
    const pdfText = (value) => String(value ?? "")
      .normalize("NFD").replace(/[\u0300-\u036f]/g, "")
      .replace(/[^\x20-\x7E]/g, " ")
      .replace(/([\\()])/g, "\\$1");
    const lines = [
      [18, "FOSTP - Releve de facturation"],
      [11, "Medecin : " + lastCalc.doctor],
      [11, "Periode : " + lastCalc.period],
      [11, ""],
      [11, "Jours travailles : " + lastCalc.worked],
      [11, "Absences medecin : " + lastCalc.absDoc],
      [11, "Consultations realisees : " + lastCalc.done],
      [11, "Rendez-vous non honores : " + lastCalc.missed],
      [15, "Montant du : " + lastCalc.amount.toLocaleString("fr-FR") + " MAD"]
    ];
    const content = "BT\n" + lines.map(([size, value], index) =>
      "/F1 " + size + " Tf\n1 0 0 1 50 " + (790 - index * 32) + " Tm\n(" + pdfText(value) + ") Tj"
    ).join("\n") + "\nET";
    const objects = [
      "<< /Type /Catalog /Pages 2 0 R >>",
      "<< /Type /Pages /Kids [3 0 R] /Count 1 >>",
      "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 5 0 R >> >> /Contents 4 0 R >>",
      "<< /Length " + content.length + " >>\nstream\n" + content + "\nendstream",
      "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>"
    ];
    let pdf = "%PDF-1.4\n";
    const offsets = [0];
    objects.forEach((object, index) => {
      offsets.push(pdf.length);
      pdf += (index + 1) + " 0 obj\n" + object + "\nendobj\n";
    });
    const xref = pdf.length;
    pdf += "xref\n0 " + (objects.length + 1) + "\n0000000000 65535 f \n";
    offsets.slice(1).forEach((offset) => { pdf += String(offset).padStart(10, "0") + " 00000 n \n"; });
    pdf += "trailer\n<< /Size " + (objects.length + 1) + " /Root 1 0 R >>\nstartxref\n" + xref + "\n%%EOF";
    const file = new Blob([pdf], { type: "application/pdf" });
    const link = document.createElement("a");
    link.href = URL.createObjectURL(file);
    link.download = "facture-" + lastCalc.period + ".pdf";
    document.body.appendChild(link);
    link.click();
    link.remove();
    setTimeout(() => URL.revokeObjectURL(link.href), 0);
    KC.toast("Facture PDF exportée");
  }

  function renderStocks() {
    document.getElementById("tblConsumables").innerHTML = D.consumables.map((c) => {
      const consumed = Math.min(c.qty, Math.max(0, Number(c.consumed) || 0));
      const remaining = c.qty - consumed;
      return (
      "<tr><td><strong>" + c.ref + "</strong><br><span style='color:#64748b;font-size:.8rem'>" + c.category +
      "</span></td><td><strong>" + c.name + '</strong></td><td class="qty">' + c.qty +
      '</td><td class="qty">' + consumed + '</td><td class="qty ' + (remaining <= 10 ? "warn" : "") + '">' + remaining +
      '</td><td><button type="button" class="btn-outline" data-edit-stock="consumable" data-stock-id="' + c.id + '">Modifier</button></td></tr>'
      );
    }).join("");
    document.getElementById("tblEquipment").innerHTML = D.equipment.map((e) =>
      "<tr><td><strong>" + e.ref + "</strong><br><span style='color:#64748b;font-size:.8rem'>" + e.category +
      "</span></td><td><strong>" + e.name + "</strong><br>" +
      (e.status === "MAINTENANCE" ? '<span class="badge b-check">En panne</span>' : '<span class="badge b-ok">Opérationnel</span>') +
      '</td><td class="qty">' + e.qty + '</td><td class="qty">' + e.inService +
      '</td><td class="qty warn">' + e.maintenance + "</td><td>" + e.unit +
      '</td><td class="actions-cell"><button type="button" class="btn-outline" data-edit-stock="equipment" data-stock-id="' + e.id + '">Modifier</button>' +
      '<button class="btn-outline" data-eq-maint="' + e.id + '">Mettre en maintenance</button></td></tr>'
    ).join("");
  }

  function renderPatients() {
    document.querySelector("#tblPatients tbody").innerHTML = D.patients.map((p) =>
      "<tr><td>" + p.firstName + " " + p.lastName + "</td><td>" + (p.ppr || "—") + "</td><td>" + p.email +
      "</td><td>" + p.cin + "</td><td>" + p.phone + "</td><td>" + p.blood + "</td>" +
      "<td>" + (p.active !== false ? '<span class="badge b-ok">Actif</span>' : '<span class="badge b-off">Désactivé</span>') + "</td>" +
      '<td class="actions-cell"><button type="button" class="btn-outline" data-edit-patient="' + p.id + '">Modifier</button></td></tr>'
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

  document.getElementById("calDate").onchange = (e) => {
    if (!e.target.value) return;
    const [year, month, day] = e.target.value.split("-").map(Number);
    cursor = new Date(year, month - 1, day);
    renderAgenda();
  };
  document.getElementById("rescheduleDate").onchange = populateRescheduleTimes;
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
    const availabilityId = Number(f.availabilityId);
    delete f.availabilityId;
    const existing = D.availabilities.find((slot) => slot.id === availabilityId);
    if (existing) Object.assign(existing, f);
    else D.availabilities.push({ id: KC.nextId(D.availabilities), status: "AVAILABLE", ...f });
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    renderSlots();
    KC.toast(existing ? "Disponibilité modifiée" : "Disponibilité ajoutée");
  };

  document.getElementById("formReschedule").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    const appointment = D.appointments.find((a) => a.id === Number(f.appointmentId));
    if (!appointment) return;
    if (f.date === appointment.date) {
      KC.toast("Choisissez une nouvelle date pour reporter ce rendez-vous");
      return;
    }
    if (!availableTimes(appointment, f.date).includes(f.time)) {
      KC.toast("Choisissez un créneau disponible pour ce médecin");
      populateRescheduleTimes();
      return;
    }
    appointment.date = f.date;
    appointment.time = f.time;
    appointment.status = "PLANNED";
    appointment.attendance = null;
    KC.saveAppointments();
    const [year, month, day] = f.date.split("-").map(Number);
    cursor = new Date(year, month - 1, day);
    mode = "day";
    document.querySelectorAll("#calMode [data-mode]").forEach((button) => {
      button.classList.toggle("active", button.dataset.mode === "day");
    });
    e.target.closest(".modal-bg").classList.remove("open");
    renderAgenda();
    KC.toast("Rendez-vous reporté pour " + appointment.patient);
  };

  function genTempPassword() {
    const chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789@#$";
    let out = "";
    for (let i = 0; i < 10; i++) out += chars[Math.floor(Math.random() * chars.length)];
    return out;
  }

  document.querySelector('[data-open="modalPatient"]')?.addEventListener("click", () => {
    const form = document.getElementById("formPatient");
    form.reset();
    form.elements.patientId.value = "";
    document.getElementById("patPassword").value = genTempPassword();
    document.getElementById("patientModalTitle").textContent = "Nouveau patient";
    document.getElementById("patientSubmit").textContent = "Enregistrer";
  });

  document.querySelector('[data-open="modalAvail"]')?.addEventListener("click", () => {
    const form = document.getElementById("formAvail");
    form.reset();
    form.elements.availabilityId.value = "";
    document.getElementById("availModalTitle").textContent = "Ajouter une disponibilité";
    document.getElementById("availSubmit").textContent = "Enregistrer";
  });

  document.getElementById("btnGenPatPass")?.addEventListener("click", () => {
    document.getElementById("patPassword").value = genTempPassword();
  });

  document.getElementById("formPatient").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    const patientId = Number(f.patientId);
    const existing = D.patients.find((patient) => patient.id === patientId);
    const patientData = {
      firstName: f.firstName.trim(),
      lastName: f.lastName.trim(),
      email: f.email.trim(),
      cin: f.cin.trim(),
      phone: (f.phone || "").trim(),
      ppr: f.ppr,
      blood: f.blood,
      password: f.password.trim()
    };
    if (existing) Object.assign(existing, patientData);
    else D.patients.push({ id: KC.nextId(D.patients), active: true, mustChangePassword: true, ...patientData });
    e.target.closest(".modal-bg").classList.remove("open");
    e.target.reset();
    renderPatients();
    KC.toast(existing ? "Patient modifié" : "Patient créé — mot de passe temporaire prêt");
  };

  document.getElementById("formStock").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    const isEquipment = f.stockType === "equipment";
    const items = isEquipment ? D.equipment : D.consumables;
    const item = items.find((entry) => entry.id === Number(f.stockId));
    if (!item) return;
    item.ref = f.ref.trim();
    item.category = f.category.trim();
    item.name = f.name.trim();
    item.qty = Math.max(0, Number(f.qty) || 0);
    if (isEquipment) {
      item.maintenance = Math.min(item.qty, Math.max(0, Number(f.maintenance) || 0));
      item.inService = item.qty - item.maintenance;
      item.unit = f.unit.trim();
      item.status = item.maintenance > 0 ? "MAINTENANCE" : "OK";
    } else {
      item.consumed = Math.min(item.qty, Math.max(0, Number(item.consumed) || 0) + Math.max(0, Number(f.consumed) || 0));
    }
    KC.saveStock();
    e.target.closest(".modal-bg").classList.remove("open");
    renderStocks();
    KC.toast("Élément du stock modifié");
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
      if (!pdf) { KC.toast("Aucun document importé"); return; }
      const w = window.open("");
      if (w) {
        if (pdf.type && pdf.type.startsWith("image/")) {
          w.document.write('<title>' + pdf.name + '</title><style>body{margin:0;padding:20px;background:#f4f7fb;font-family:sans-serif;text-align:center}p{color:#526276}img{display:block;max-width:100%;height:auto;margin:16px auto;cursor:zoom-in;transition:max-width .2s}img.zoomed{max-width:none;cursor:zoom-out}</style><p>Cliquez sur l’image pour zoomer ou dézoomer.</p><img id="imagePreview" src="' + pdf.dataUrl + '" alt="' + pdf.name + '">');
          const image = w.document.getElementById("imagePreview");
          image?.addEventListener("click", () => image.classList.toggle("zoomed"));
        } else {
          w.document.write('<title>' + pdf.name + '</title><embed src="' + pdf.dataUrl + '" type="application/pdf" width="100%" height="100%">');
        }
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
      if (!a || !canRecordAttendance(a)) {
        KC.toast("La présence est disponible à l’heure du rendez-vous");
        return;
      }
      if (a) a.attendance = att.dataset.att;
      KC.saveAppointments();
      renderAgenda();
      if (att.dataset.att === "PRESENT") {
        createMedicalRecord(a);
        renderRecords();
        KC.showView("consultations");
        KC.toast("Présence confirmée — dossier médical créé");
        return;
      }
      KC.toast(att.dataset.att === "PRESENT" ? "Marqué présent" : "Marqué absent");
    }
    const reschedule = e.target.closest("[data-reschedule]");
    if (reschedule) {
      const appointment = D.appointments.find((a) => a.id === Number(reschedule.dataset.reschedule));
      if (!appointment) return;
      document.querySelector('#formReschedule [name="appointmentId"]').value = appointment.id;
      const originalDate = dateFromIso(appointment.date);
      originalDate.setDate(originalDate.getDate() + 1);
      document.querySelector('#formReschedule [name="date"]').min = iso(originalDate);
      document.querySelector('#formReschedule [name="date"]').value = nextAvailableDate(appointment);
      document.getElementById("rescheduleDetails").textContent = appointment.patient + " · " + appointment.doctor;
      populateRescheduleTimes();
      document.getElementById("modalReschedule").classList.add("open");
      return;
    }
    const rescheduleTime = e.target.closest("[data-reschedule-time]");
    if (rescheduleTime) {
      document.getElementById("rescheduleTime").value = rescheduleTime.dataset.rescheduleTime;
      document.querySelectorAll("[data-reschedule-time]").forEach((slot) => slot.classList.toggle("active", slot === rescheduleTime));
      document.getElementById("confirmReschedule").disabled = false;
      return;
    }
    const editAvailability = e.target.closest("[data-edit-avail]");
    if (editAvailability) {
      const slot = D.availabilities.find((item) => item.id === Number(editAvailability.dataset.editAvail));
      if (!slot) return;
      const form = document.getElementById("formAvail");
      form.elements.availabilityId.value = slot.id;
      form.elements.doctor.value = slot.doctor;
      form.elements.day.value = slot.day;
      form.elements.start.value = slot.start;
      form.elements.end.value = slot.end;
      form.elements.month.value = slot.month;
      document.getElementById("availModalTitle").textContent = "Modifier une disponibilité";
      document.getElementById("availSubmit").textContent = "Enregistrer les modifications";
      document.getElementById("modalAvail").classList.add("open");
      return;
    }
    const deleteAvailability = e.target.closest("[data-delete-avail]");
    if (deleteAvailability) {
      const index = D.availabilities.findIndex((item) => item.id === Number(deleteAvailability.dataset.deleteAvail));
      if (index < 0) return;
      if (!window.confirm("Supprimer cette disponibilité ?")) return;
      D.availabilities.splice(index, 1);
      renderSlots();
      KC.toast("Disponibilité supprimée");
      return;
    }
    if (e.target.dataset.toast) KC.toast(e.target.dataset.toast);
    const editStock = e.target.closest("[data-edit-stock]");
    if (editStock) {
      const isEquipment = editStock.dataset.editStock === "equipment";
      const items = isEquipment ? D.equipment : D.consumables;
      const item = items.find((entry) => entry.id === Number(editStock.dataset.stockId));
      if (!item) return;
      const form = document.getElementById("formStock");
      form.elements.stockType.value = isEquipment ? "equipment" : "consumable";
      form.elements.stockId.value = item.id;
      form.elements.ref.value = item.ref;
      form.elements.category.value = item.category;
      form.elements.name.value = item.name;
      form.elements.qty.value = item.qty;
      form.elements.consumed.value = "";
      form.elements.inService.value = isEquipment ? item.inService : "";
      form.elements.maintenance.value = isEquipment ? item.maintenance : "";
      form.elements.unit.value = isEquipment ? item.unit : "";
      document.getElementById("stockEquipmentFields").hidden = !isEquipment;
      document.getElementById("stockConsumableFields").hidden = isEquipment;
      document.getElementById("stockConsumedHint").textContent = isEquipment
        ? ""
        : "Déjà consommée : " + (item.consumed || 0) + ". La nouvelle quantité sera ajoutée à ce total.";
      document.getElementById("stockModalTitle").textContent = isEquipment ? "Modifier le matériel" : "Modifier le produit consommable";
      document.getElementById("modalStock").classList.add("open");
      return;
    }
    if (e.target.dataset.eqMaint) {
      const eq = D.equipment.find((x) => x.id == e.target.dataset.eqMaint);
      if (!eq || eq.inService <= 0) {
        KC.toast("Aucun matériel supplémentaire à mettre en maintenance");
        return;
      }
      eq.maintenance += 1;
      eq.inService = eq.qty - eq.maintenance;
      eq.status = "MAINTENANCE";
      KC.saveStock();
      renderStocks(); KC.toast("Une unité a été mise en maintenance");
    }
    const editPatient = e.target.closest("[data-edit-patient]");
    if (editPatient) {
      const patient = D.patients.find((item) => item.id === Number(editPatient.dataset.editPatient));
      if (!patient) return;
      const form = document.getElementById("formPatient");
      form.elements.patientId.value = patient.id;
      form.elements.firstName.value = patient.firstName;
      form.elements.lastName.value = patient.lastName;
      form.elements.email.value = patient.email;
      form.elements.cin.value = patient.cin;
      form.elements.phone.value = patient.phone || "";
      form.elements.ppr.value = patient.ppr || "";
      form.elements.blood.value = patient.blood || "O+";
      form.elements.password.value = patient.password || "";
      document.getElementById("patientModalTitle").textContent = "Modifier le patient";
      document.getElementById("patientSubmit").textContent = "Enregistrer les modifications";
      document.getElementById("modalPatient").classList.add("open");
      return;
    }
  });

  ["qDoctorAvail", "filterAvailMonth", "filterAvailSpec"].forEach((id) => {
    document.getElementById(id).addEventListener(id === "qDoctorAvail" ? "input" : "change", renderSlots);
  });
  document.getElementById("filterAvailUnit").addEventListener("change", () => {
    fillAvailabilitySpecialities();
    renderSlots();
  });
  document.getElementById("btnCalc").onclick = calculateBilling;
  document.getElementById("btnBillExport").onclick = exportBilling;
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
    const allowedTypes = ["application/pdf", "image/png", "image/jpeg", "image/webp"];
    if (!allowedTypes.includes(file.type)) {
      KC.toast("Choisissez un PDF, PNG, JPEG ou WebP");
      return;
    }
    if (file.size > 4 * 1024 * 1024) {
      KC.toast("Document trop volumineux (max 4 Mo)");
      return;
    }
    const reader = new FileReader();
    reader.onload = () => {
      KC.consultPdf.set(key, { name: file.name, type: file.type, dataUrl: reader.result });
      const recId = Number(String(key).replace("record-", ""));
      const rec = D.records.find((r) => r.id === recId);
      if (rec) rec.docs = Math.max(1, (rec.docs || 0));
      renderRecords();
      KC.toast("Document importé — visible pour le patient");
    };
    reader.onerror = () => KC.toast("Échec de lecture du document");
    reader.readAsDataURL(file);
  });
  refresh();
})();
