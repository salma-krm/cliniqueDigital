(function () {
  const D = KC.data;
  const ME = "Leila Mansouri";
  const DAYS = { Dimanche: 0, Lundi: 1, Mardi: 2, Mercredi: 3, Jeudi: 4, Vendredi: 5, Samedi: 6 };
  const DAY_NAMES = ["Dimanche", "Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi", "Samedi"];
  const MONTHS = ["janvier", "février", "mars", "avril", "mai", "juin", "juillet", "août", "septembre", "octobre", "novembre", "décembre"];
  const SLOT_MIN = 30;
  const DEMO_TODAY = "2026-09-04";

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

    const monthLabel = MONTHS[Number(period.slice(5)) - 1] + " " + period.slice(0, 4);
    let dayCount = 0;
    let html = "";

    docs.forEach((doc) => {
      const key = doctorKey(doc);
      const ranges = D.availabilities.filter((s) =>
        s.doctor === key && s.status === "AVAILABLE" && s.month === period
      );

      html += '<div class="agenda-doctor"><h3>Dr. ' + doc.firstName + " " + doc.lastName +
        " <span>· " + spec + "</span></h3>" +
        '<p class="agenda-pick-hint">Cochez un jour pour afficher les créneaux de 30 min</p></div>';

      if (!ranges.length) {
        html += '<p class="empty">Aucune disponibilité publiée en ' + monthLabel + ".</p>";
        return;
      }

      const dayItems = [];
      ranges.forEach((range) => {
        datesForDayInMonth(range.day, period).forEach((date) => {
          if (date < DEMO_TODAY) return;
          const hours = halfHourSlots(range.start, range.end);
          const free = hours.filter((t) => !isTaken(key, date, t)).length;
          if (!free) return;
          dayItems.push({ date, range, hours, free, key });
        });
      });
      dayItems.sort((a, b) => a.date.localeCompare(b.date));
      dayCount += dayItems.length;

      if (!dayItems.length) {
        html += '<p class="empty">Aucune disponibilité à partir d’aujourd’hui pour ' + monthLabel + ".</p>";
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
      : "Aucune disponibilité pour " + monthLabel + ".";
    box.innerHTML = html || '<p class="empty">Aucune disponibilité pour cette période.</p>';
  }

  function badgeStatus(status) {
    const STATUS_FR = { PLANNED: "Planifié", CONFIRMED: "Confirmé", DONE: "Terminé", CANCELLED: "Annulé" };
    const map = { PLANNED: "b-planned", CONFIRMED: "b-confirmed", DONE: "b-done", CANCELLED: "b-cancelled" };
    return '<span class="badge ' + (map[status] || "") + '">' + (STATUS_FR[status] || status) + "</span>";
  }

  function renderMyAppts() {
    const month = document.getElementById("myApptMonth")?.value || "";
    const status = document.getElementById("myApptStatus")?.value || "";
    let list = D.appointments.filter((a) =>
      a.patient === ME &&
      (a.status === "PLANNED" || a.status === "CONFIRMED")
    );
    if (month) list = list.filter((a) => (a.date || "").slice(5, 7) === month);
    if (status) list = list.filter((a) => a.status === status);
    list.sort((a, b) => (a.date + a.time).localeCompare(b.date + b.time));

    document.getElementById("myApptCount").textContent = list.length + " rendez-vous";
    document.getElementById("myApptList").innerHTML = list.map((a) => {
      const doc = doctorOf(a.doctor);
      const speciality = doc ? doc.speciality : "";
      return '<div class="rdv-card"><div class="rdv-time">' + a.time + '</div><div class="grow">' +
        '<div class="who">' + (doc ? "Dr. " + doc.firstName + " " + doc.lastName : a.doctor) +
        " " + badgeStatus(a.status) + "</div>" +
        '<div class="meta">' + labelDate(a.date) +
        (speciality ? " · " + speciality : "") +
        (doc && doc.unit ? " · " + doc.unit : "") +
        "</div></div></div>";
    }).join("") || '<p class="empty">Aucun rendez-vous pour ces filtres</p>';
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
    const items = [];
    past.forEach((a) => {
      const doc = doctorOf(a.doctor);
      items.push({
        date: a.date,
        time: a.time,
        doctor: doc ? "Dr. " + doc.firstName + " " + doc.lastName : a.doctor,
        speciality: doc ? doc.speciality : "",
        status: a.status,
        pdfKey: findRecordPdfKey(ME, a.date, a.time)
      });
    });
    D.records.filter((r) => r.patient === ME).forEach((r) => {
      if (items.some((i) => i.date === r.date && i.time === r.time)) return;
      const doc = doctorOf(r.doctor);
      items.push({
        date: r.date,
        time: r.time,
        doctor: doc ? "Dr. " + doc.firstName + " " + doc.lastName : r.doctor,
        speciality: r.speciality,
        status: r.cancelled ? "CANCELLED" : "DONE",
        pdfKey: "record-" + r.id
      });
    });
    document.getElementById("histCount").textContent = items.length + " consultation(s)";
    document.getElementById("histList").innerHTML = items.map((i, idx) =>
      '<div class="rec-card"><div class="grow">' +
      '<div class="who">' + i.doctor + (i.speciality ? " · " + i.speciality : "") + "</div>" +
      '<div class="meta">RDV : ' + i.date + (i.time ? " · " + i.time : "") + "</div>" +
      "</div>" +
      '<div class="rec-side">' +
      '<button type="button" class="btn btn-sm btn-primary" data-view-pdf="' + idx + '">Consulter</button>' +
      (i.status === "DONE" ? '<span class="badge b-ok">Terminée</span>' : '<span class="badge b-off">Annulée</span>') +
      "</div></div>"
    ).join("") || '<p class="empty">Aucun historique pour le moment</p>';

    window._histItems = items;
  }

  function openConsultPdf(item) {
    if (!item) return;
    const pdf = item.pdfKey && KC.consultPdf ? KC.consultPdf.get(item.pdfKey) : null;
    const frame = document.getElementById("pdfFrame");
    const empty = document.getElementById("pdfEmpty");
    document.getElementById("pdfModalTitle").textContent = "Dossier — " + (item.doctor || "ordonnance");
    document.getElementById("pdfPatientMeta").textContent =
      (item.speciality || "") + " · " + item.date + (item.time ? " · " + item.time : "");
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
    document.getElementById("modalPdf").classList.add("open");
  }

  document.getElementById("bookUnit").onchange = fillSpecialities;
  document.getElementById("bookSpec").onchange = onSpecChange;
  document.getElementById("bookMonth").onchange = renderAgenda;
  document.getElementById("bookYear").onchange = renderAgenda;
  document.getElementById("myApptMonth").onchange = renderMyAppts;
  document.getElementById("myApptStatus").onchange = renderMyAppts;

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
    renderMyAppts();
    KC.toast("Rendez-vous confirmé à " + time);
    KC.showView("my-appts");
  };

  fillUnits();
  renderHistory();
  renderMyAppts();
})();
