(function () {
  const D = KC.data;
  const ME = "Leila Mansouri";
  const DAYS = { Dimanche: 0, Lundi: 1, Mardi: 2, Mercredi: 3, Jeudi: 4, Vendredi: 5, Samedi: 6 };
  const DAY_NAMES = ["Dimanche", "Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi", "Samedi"];
  const MONTHS = ["janvier", "février", "mars", "avril", "mai", "juin", "juillet", "août", "septembre", "octobre", "novembre", "décembre"];
  const SLOT_MIN = 30;

  function doctorOf(name) {
    return D.doctors.find((d) => name.includes(d.lastName));
  }

  function doctorKey(d) {
    return "Dr. " + d.lastName;
  }

  function pad(n) {
    return String(n).padStart(2, "0");
  }

  function iso(d) {
    return d.getFullYear() + "-" + pad(d.getMonth() + 1) + "-" + pad(d.getDate());
  }

  function labelDate(isoDate) {
    const [y, m, d] = isoDate.split("-").map(Number);
    const dt = new Date(y, m - 1, d);
    return DAY_NAMES[dt.getDay()] + " " + d + " " + MONTHS[m - 1] + " " + y;
  }

  function toMinutes(hhmm) {
    const [h, m] = hhmm.split(":").map(Number);
    return h * 60 + m;
  }

  function fromMinutes(mins) {
    return pad(Math.floor(mins / 60)) + ":" + pad(mins % 60);
  }

  function halfHourSlots(start, end) {
    const slots = [];
    let t = toMinutes(start);
    const endM = toMinutes(end);
    while (t + SLOT_MIN <= endM) {
      slots.push(fromMinutes(t));
      t += SLOT_MIN;
    }
    return slots;
  }

  function datesForDayInMonth(dayName, yearMonth) {
    const [y, m] = yearMonth.split("-").map(Number);
    const want = DAYS[dayName];
    const dates = [];
    const d = new Date(y, m - 1, 1);
    while (d.getMonth() === m - 1) {
      if (d.getDay() === want) dates.push(iso(d));
      d.setDate(d.getDate() + 1);
    }
    return dates;
  }

  function isTaken(doctor, date, time) {
    return D.appointments.some((a) =>
      a.doctor === doctor &&
      a.date === date &&
      a.time === time &&
      a.status !== "CANCELLED"
    );
  }

  function selectedPeriod() {
    const y = document.getElementById("bookYear").value;
    const m = document.getElementById("bookMonth").value;
    if (!y || !m) return "";
    return y + "-" + m;
  }

  function doctorsForSelection() {
    const unit = document.getElementById("bookUnit").value;
    const spec = document.getElementById("bookSpec").value;
    if (!unit || !spec) return [];
    return D.doctors.filter((d) =>
      d.active !== false && d.unit === unit && d.speciality === spec
    );
  }

  function clearAgenda(msg) {
    document.getElementById("slots").innerHTML = "";
    document.getElementById("slotHint").textContent = msg;
  }

  function setPeriodEnabled(on) {
    document.getElementById("bookMonth").disabled = !on;
    document.getElementById("bookYear").disabled = !on;
    if (!on) {
      document.getElementById("bookMonth").value = "";
      document.getElementById("bookYear").value = "";
    }
  }

  function fillUnits() {
    document.getElementById("bookUnit").innerHTML = '<option value="">Choisir une unité</option>' +
      D.units.filter((u) => u.active !== false).map((u) => '<option value="' + u.name + '">' + u.name + "</option>").join("");
  }

  function fillSpecialities() {
    const unit = document.getElementById("bookUnit").value;
    const sel = document.getElementById("bookSpec");
    if (!unit) {
      sel.disabled = true;
      sel.innerHTML = '<option value="">D’abord choisir une unité</option>';
      setPeriodEnabled(false);
      clearAgenda("Choisissez l’unité, la spécialité, le mois et l’année pour voir les disponibilités.");
      return;
    }
    const specs = D.specialities.filter((s) =>
      s.active !== false &&
      (s.units || []).includes(unit) &&
      D.doctors.some((d) => d.active !== false && d.unit === unit && d.speciality === s.name)
    );
    sel.disabled = !specs.length;
    sel.innerHTML = specs.length
      ? '<option value="">Choisir une spécialité</option>' + specs.map((s) => "<option>" + s.name + "</option>").join("")
      : '<option value="">Aucune spécialité disponible</option>';
    setPeriodEnabled(false);
    clearAgenda(specs.length
      ? "Choisissez une spécialité, puis le mois et l’année."
      : "Aucune spécialité avec médecin dans cette unité.");
  }

  function onSpecChange() {
    const spec = document.getElementById("bookSpec").value;
    if (!spec) {
      setPeriodEnabled(false);
      clearAgenda("Choisissez une spécialité, puis le mois et l’année.");
      return;
    }
    setPeriodEnabled(true);
    if (!document.getElementById("bookMonth").value) document.getElementById("bookMonth").value = "09";
    if (!document.getElementById("bookYear").value) document.getElementById("bookYear").value = "2026";
    renderAgenda();
  }

  function renderAgenda() {
    const unit = document.getElementById("bookUnit").value;
    const spec = document.getElementById("bookSpec").value;
    const period = selectedPeriod();
    const box = document.getElementById("slots");

    if (!unit || !spec || !period) {
      clearAgenda(!unit
        ? "Choisissez l’unité, la spécialité, le mois et l’année pour voir les disponibilités."
        : !spec
          ? "Choisissez une spécialité, puis le mois et l’année."
          : "Choisissez le mois et l’année pour afficher l’agenda.");
      return;
    }

    const docs = doctorsForSelection();
    if (!docs.length) {
      box.innerHTML = '<p class="empty">Aucun médecin pour cette spécialité dans cette unité.</p>';
      document.getElementById("slotHint").textContent = "Aucun médecin trouvé.";
      return;
    }

    let dayCount = 0;
    let html = "";
    const monthLabel = MONTHS[Number(period.slice(5)) - 1] + " " + period.slice(0, 4);

    docs.forEach((doc) => {
      const key = doctorKey(doc);
      const ranges = D.availabilities.filter((s) => s.doctor === key && s.status === "AVAILABLE");
      if (!ranges.length) {
        html += '<div class="agenda-day"><div class="agenda-day-head"><div><strong>Dr. ' +
          doc.firstName + " " + doc.lastName + "</strong>" +
          '<span class="agenda-range">' + spec + " · aucune disponibilité publiée</span></div></div></div>";
        return;
      }

      html += '<div class="agenda-doctor"><h3>Dr. ' + doc.firstName + " " + doc.lastName +
        " <span>· " + spec + "</span></h3>" +
        '<p class="agenda-pick-hint">Cochez un jour pour afficher les créneaux de 30 min</p></div>';

      const dayItems = [];
      ranges.forEach((range) => {
        datesForDayInMonth(range.day, period).forEach((date) => {
          const hours = halfHourSlots(range.start, range.end);
          const free = hours.filter((t) => !isTaken(key, date, t)).length;
          dayItems.push({ date, range, hours, free, key });
        });
      });
      dayItems.sort((a, b) => a.date.localeCompare(b.date));
      dayCount += dayItems.length;

      if (!dayItems.length) {
        html += '<p class="empty">Aucun jour de disponibilité dans ce mois.</p>';
        return;
      }

      html += '<div class="day-pick-list">';
      dayItems.forEach((item, idx) => {
        const id = "day-" + key.replace(/\W/g, "") + "-" + item.date + "-" + idx;
        const hoursHtml = item.hours.map((t) => {
          const taken = isTaken(item.key, item.date, t);
          if (taken) {
            return '<span class="agenda-slot taken" title="Déjà réservé">' + t + "<small>Pris</small></span>";
          }
          return '<button type="button" class="agenda-slot free" data-book-date="' + item.date +
            '" data-book-doctor="' + item.key + '" data-book-time="' + t +
            '" title="Réserver ' + t + '">' + t + "<small>Libre</small></button>";
        }).join("");

        html += '<div class="day-pick-card">' +
          '<label class="day-pick" for="' + id + '">' +
          '<input type="checkbox" class="day-pick-cb" id="' + id + '" data-day-toggle="' + id + '-hours">' +
          '<span class="day-pick-body">' +
          "<strong>" + labelDate(item.date) + "</strong>" +
          '<span class="agenda-range">' + item.range.start + " – " + item.range.end +
          " · Dr. " + doc.lastName + "</span></span>" +
          '<span class="badge b-ok">' + item.free + " libre(s)</span>" +
          "</label>" +
          '<div class="agenda-hours day-hours" id="' + id + '-hours" hidden>' + hoursHtml + "</div>" +
          "</div>";
      });
      html += "</div>";
    });

    document.getElementById("slotHint").textContent = dayCount
      ? dayCount + " jour(s) disponible(s) en " + monthLabel + " — cochez un jour pour choisir l’heure"
      : "Aucun jour disponible pour " + monthLabel + ".";
    box.innerHTML = html || '<p class="empty">Aucune disponibilité pour cette période.</p>';
  }

  function findRecordPdfKey(patient, date, time) {
    const rec = D.records.find((r) =>
      r.patient === patient &&
      r.date === date &&
      (!time || r.time === time)
    ) || D.records.find((r) => r.patient === patient && r.date === date);
    return rec ? "record-" + rec.id : null;
  }

  function renderHistory() {
    const past = D.appointments.filter((a) => a.patient === ME && (a.status === "DONE" || a.status === "CANCELLED"));
    const notes = D.notes.filter((n) => n.patient === ME);
    const items = [];
    past.forEach((a) => {
      const doc = doctorOf(a.doctor);
      const note = notes.find((n) => n.appointment.indexOf(a.time) !== -1 || n.appointment.indexOf(a.date.slice(8)) !== -1);
      items.push({
        date: a.date,
        time: a.time,
        doctor: doc ? "Dr. " + doc.firstName + " " + doc.lastName : a.doctor,
        speciality: doc ? doc.speciality : "",
        note: note ? note.content : "Aucune note pour cette consultation.",
        status: a.status,
        pdfKey: findRecordPdfKey(ME, a.date, a.time)
      });
    });
    D.records.filter((r) => r.patient === ME).forEach((r) => {
      if (items.some((i) => i.date === r.date && i.time === r.time)) return;
      const doc = doctorOf(r.doctor);
      const note = notes.find((n) =>
        n.appointment.indexOf(r.time) !== -1 ||
        n.appointment.indexOf(r.date.slice(8)) !== -1 ||
        n.appointment.indexOf(r.date.split("-").reverse().join("/")) !== -1
      );
      items.push({
        date: r.date,
        time: r.time,
        doctor: doc ? "Dr. " + doc.firstName + " " + doc.lastName : r.doctor,
        speciality: r.speciality,
        note: note ? note.content : "Aucune note pour cette consultation.",
        status: r.cancelled ? "CANCELLED" : "DONE",
        pdfKey: "record-" + r.id
      });
    });
    document.getElementById("histCount").textContent = items.length + " consultation(s)";
    document.getElementById("histList").innerHTML = items.map((i, idx) => {
      const pdf = i.pdfKey ? KC.consultPdf.get(i.pdfKey) : null;
      return '<div class="rec-card"><div class="grow">' +
        '<div class="who">' + i.doctor + (i.speciality ? " · " + i.speciality : "") + "</div>" +
        '<div class="meta">RDV : ' + i.date + (i.time ? " · " + i.time : "") + "</div>" +
        '<div class="meta" style="margin-top:8px;color:var(--navy-d)"><strong>Notes :</strong> ' + i.note + "</div>" +
        (pdf
          ? '<div class="meta" style="margin-top:6px">PDF : ' + pdf.name + "</div>"
          : '<div class="meta" style="margin-top:6px;color:#b45309">PDF non encore importé par la secrétaire</div>') +
        "</div>" +
        '<div class="rec-side">' +
        '<button type="button" class="btn btn-sm btn-ghost" data-view-pdf="' + idx + '">Consulter</button>' +
        (i.status === "DONE" ? '<span class="badge b-ok">Terminée</span>' : '<span class="badge b-off">Annulée</span>') +
        "</div></div>";
    }).join("") || '<p class="empty">Aucun historique pour le moment</p>';

    window._histItems = items;
  }

  let currentPdfUrl = null;
  let currentPdfName = "consultation-fostp.pdf";

  function openConsultPdf(item) {
    if (!item) return;
    const pdf = item.pdfKey ? KC.consultPdf.get(item.pdfKey) : null;

    document.getElementById("pdfRecap").innerHTML =
      '<div class="pdf-sheet">' +
      '<div class="pdf-brand"><span class="logo">F</span><div><strong>FOSTP</strong><small>Récapitulatif de consultation</small></div></div>' +
      '<h2>Consultation médicale</h2>' +
      '<p class="pdf-meta">Patient : <strong>' + ME + "</strong> · PPR FTP-18491</p>" +
      '<table class="pdf-table">' +
      "<tr><th>Médecin</th><td>" + item.doctor + "</td></tr>" +
      "<tr><th>Spécialité</th><td>" + (item.speciality || "—") + "</td></tr>" +
      "<tr><th>Date / heure</th><td>" + item.date + (item.time ? " · " + item.time : "") + "</td></tr>" +
      "<tr><th>Statut</th><td>" + (item.status === "DONE" ? "Terminée" : "Annulée") + "</td></tr>" +
      "</table>" +
      '<div class="pdf-notes"><h4>Notes du médecin</h4><p>' + item.note + "</p></div>" +
      "</div>";

    const frame = document.getElementById("pdfFrame");
    const empty = document.getElementById("pdfEmpty");
    const actions = document.getElementById("pdfActions");

    if (currentPdfUrl && currentPdfUrl.indexOf("blob:") === 0) URL.revokeObjectURL(currentPdfUrl);
    currentPdfUrl = null;

    if (pdf && pdf.dataUrl) {
      currentPdfUrl = pdf.dataUrl;
      currentPdfName = pdf.name || "consultation.pdf";
      frame.src = pdf.dataUrl;
      frame.hidden = false;
      if (empty) empty.hidden = true;
      if (actions) actions.hidden = false;
    } else {
      frame.removeAttribute("src");
      frame.hidden = true;
      if (empty) empty.hidden = false;
      if (actions) actions.hidden = true;
      KC.toast("Aucun PDF importé pour cette consultation");
    }
    document.getElementById("modalPdf").classList.add("open");
  }

  document.getElementById("bookUnit").onchange = fillSpecialities;
  document.getElementById("bookSpec").onchange = onSpecChange;
  document.getElementById("bookMonth").onchange = renderAgenda;
  document.getElementById("bookYear").onchange = renderAgenda;

  document.body.addEventListener("change", (e) => {
    const cb = e.target.closest(".day-pick-cb");
    if (!cb) return;
    const hoursId = cb.dataset.dayToggle;
    const hoursEl = document.getElementById(hoursId);
    if (cb.checked) {
      document.querySelectorAll(".day-pick-cb").forEach((other) => {
        if (other === cb) return;
        other.checked = false;
        const otherHours = document.getElementById(other.dataset.dayToggle);
        if (otherHours) otherHours.hidden = true;
        other.closest(".day-pick-card")?.classList.remove("open");
      });
      if (hoursEl) hoursEl.hidden = false;
      cb.closest(".day-pick-card")?.classList.add("open");
    } else {
      if (hoursEl) hoursEl.hidden = true;
      cb.closest(".day-pick-card")?.classList.remove("open");
    }
  });

  document.body.addEventListener("click", (e) => {
    const pdfBtn = e.target.closest("[data-view-pdf]");
    if (pdfBtn) {
      openConsultPdf((window._histItems || [])[Number(pdfBtn.dataset.viewPdf)]);
      return;
    }
    const slot = e.target.closest("[data-book-time]");
    if (!slot) return;
    const docVal = slot.dataset.bookDoctor;
    const doc = doctorOf(docVal);
    document.getElementById("bookDoctorKey").value = docVal;
    document.getElementById("bookDoctorName").value = doc ? "Dr. " + doc.firstName + " " + doc.lastName : docVal;
    document.getElementById("bookSpecName").value = document.getElementById("bookSpec").value;
    document.getElementById("bookUnitName").value = document.getElementById("bookUnit").value;
    document.getElementById("bookDay").value = labelDate(slot.dataset.bookDate);
    document.getElementById("bookTime").value = slot.dataset.bookTime + " (30 min)";
    document.getElementById("bookDate").value = slot.dataset.bookDate;
    document.getElementById("modalBook").classList.add("open");
  });

  document.getElementById("formBook").onsubmit = (e) => {
    e.preventDefault();
    const f = Object.fromEntries(new FormData(e.target));
    const docVal = document.getElementById("bookDoctorKey").value;
    const time = (f.time || "").replace(" (30 min)", "");
    if (isTaken(docVal, f.date, time)) {
      KC.toast("Ce créneau vient d’être pris");
      renderAgenda();
      e.target.closest(".modal-bg").classList.remove("open");
      return;
    }
    D.appointments.push({
      id: KC.nextId(D.appointments),
      patient: ME,
      doctor: docVal,
      date: f.date,
      time: time,
      status: "PLANNED"
    });
    e.target.closest(".modal-bg").classList.remove("open");
    renderAgenda();
    KC.toast("Rendez-vous confirmé à " + time);
    KC.showView("home");
  };

  fillUnits();
  renderHistory();
  document.getElementById("btnDownloadPdf")?.addEventListener("click", () => {
    if (!currentPdfUrl) { KC.toast("Aucun PDF à télécharger"); return; }
    const a = document.createElement("a");
    a.href = currentPdfUrl;
    a.download = currentPdfName;
    a.click();
    KC.toast("Téléchargement du PDF");
  });
  document.getElementById("btnPrintPdf")?.addEventListener("click", () => {
    const frame = document.getElementById("pdfFrame");
    if (!currentPdfUrl || !frame?.contentWindow) {
      KC.toast("Aucun PDF à imprimer");
      return;
    }
    frame.contentWindow.focus();
    frame.contentWindow.print();
  });
})();
