window.KC_DATA = {
  patients: [
    { id: 1, firstName: "Leila", lastName: "Mansouri", email: "leila.m@mail.com", cin: "AB123456", phone: "0611223344", blood: "O+", ppr: "FTP-18491", password: "TempPat1!", active: true, mustChangePassword: true },
    { id: 2, firstName: "Karim", lastName: "Benali", email: "karim.b@mail.com", cin: "CD789012", phone: "0622334455", blood: "A+", ppr: "FTP-18490", password: "TempPat2!", active: true, mustChangePassword: true },
    { id: 3, firstName: "Amal", lastName: "Khalil", email: "amal.k@mail.com", cin: "EF345678", phone: "0633445566", blood: "B-", ppr: "FTP-18488", password: "TempPat3!", active: false, mustChangePassword: true },
    { id: 4, firstName: "Fatima Zahra", lastName: "Ouali", email: "fz.ouali@mail.com", cin: "GH901234", phone: "0644556677", blood: "A-", ppr: "FTP-18493", password: "TempPat4!", active: true, mustChangePassword: true },
    { id: 5, firstName: "Hassan", lastName: "Bakkali", email: "h.bakkali@mail.com", cin: "IJ567890", phone: "0655667788", blood: "O-", ppr: "FTP-18492", password: "TempPat5!", active: true, mustChangePassword: true }
  ],
  doctors: [
    { id: 1, firstName: "Youssef", lastName: "El Fassi", email: "y.elfassi@fostp.ma", speciality: "Cardiologie", unit: "Unité Hay Riad - Rabat", phone: "0661122334", password: "TempDoc1!", active: true, mustChangePassword: true },
    { id: 2, firstName: "Nadia", lastName: "Cherkaoui", email: "n.cherkaoui@fostp.ma", speciality: "Dermatologie", unit: "Unité Maarif - Casablanca", phone: "0662233445", password: "TempDoc2!", active: true, mustChangePassword: true },
    { id: 3, firstName: "Omar", lastName: "Idrissi", email: "o.idrissi@fostp.ma", speciality: "Pédiatrie", unit: "Unité Hay Riad - Rabat", phone: "0663344556", password: "TempDoc3!", active: true, mustChangePassword: true }
  ],
  secretaries: [
    { id: 1, firstName: "Sara", lastName: "Amrani", email: "sara.a@fostp.ma", unit: "Unité Hay Riad - Rabat", phone: "0651122334", password: "TempSec1!", active: true, mustChangePassword: true },
    { id: 2, firstName: "Mehdi", lastName: "Tazi", email: "mehdi.t@fostp.ma", unit: "Unité Maarif - Casablanca", phone: "0652233445", password: "TempSec2!", active: true, mustChangePassword: true }
  ],
  units: [
    { id: 1, name: "Unité Hay Riad - Rabat", site: "Hay Riad", city: "Rabat", description: "Unité médicale Hay Riad", active: true },
    { id: 2, name: "Unité Maarif - Casablanca", site: "Maarif", city: "Casablanca", description: "Unité médicale Maarif", active: true },
    { id: 3, name: "Unité Agdal - Rabat", site: "Agdal", city: "Rabat", description: "Unité médicale Agdal", active: false }
  ],
  specialities: [
    { id: 1, name: "Cardiologie", units: ["Unité Hay Riad - Rabat", "Unité Agdal - Rabat"], active: true },
    { id: 2, name: "Dermatologie", units: ["Unité Maarif - Casablanca"], active: true },
    { id: 3, name: "Pédiatrie", units: ["Unité Hay Riad - Rabat", "Unité Maarif - Casablanca"], active: true },
    { id: 4, name: "Généraliste", units: ["Unité Agdal - Rabat"], active: false }
  ],
  appointments: [
    { id: 1, patient: "Leila Mansouri", doctor: "Dr. El Fassi", date: "2026-09-08", time: "09:30", status: "PLANNED", visa: "PENDING" },
    { id: 2, patient: "Karim Benali", doctor: "Dr. Cherkaoui", date: "2026-09-08", time: "11:00", status: "CONFIRMED" },
    { id: 3, patient: "Amal Khalil", doctor: "Dr. Idrissi", date: "2026-09-04", time: "14:00", status: "DONE" },
    { id: 4, patient: "Leila Mansouri", doctor: "Dr. Cherkaoui", date: "2026-09-01", time: "09:00", status: "CANCELLED" },
    { id: 5, patient: "Fatima Zahra Ouali", doctor: "Dr. El Fassi", date: "2026-09-03", time: "09:00", status: "CONFIRMED", attendance: "PRESENT", visa: "OK" },
    { id: 6, patient: "Karim Benali", doctor: "Dr. El Fassi", date: "2026-09-03", time: "09:30", status: "CONFIRMED", attendance: "TO_CHECK" },
    { id: 7, patient: "Leila Mansouri", doctor: "Dr. Cherkaoui", date: "2026-09-08", time: "10:00", status: "PLANNED", attendance: null },
    { id: 8, patient: "Leila Mansouri", doctor: "Dr. El Fassi", date: "2026-06-15", time: "10:00", status: "DONE", visa: "OK" },
    { id: 9, patient: "Hassan Bakkali", doctor: "Dr. El Fassi", date: "2026-09-04", time: "08:30", status: "PLANNED", visa: "PENDING" },
    { id: 10, patient: "Hassan Bakkali", doctor: "Dr. Cherkaoui", date: "2026-09-08", time: "11:30", status: "CONFIRMED" },
    { id: 11, patient: "Amal Khalil", doctor: "Dr. Cherkaoui", date: "2026-09-01", time: "10:30", status: "CONFIRMED" },
    { id: 12, patient: "Leila Mansouri", doctor: "Dr. El Fassi", date: "2026-09-04", time: "09:00", status: "CONFIRMED", visa: "OK" },
    { id: 13, patient: "Fatima Zahra Ouali", doctor: "Dr. El Fassi", date: "2026-09-04", time: "10:00", status: "CONFIRMED", attendance: "PRESENT", visa: "OK" },
    { id: 14, patient: "Karim Benali", doctor: "Dr. El Fassi", date: "2026-09-04", time: "10:30", status: "PLANNED", visa: "PENDING" }
  ],
  records: [
    { id: 1, patient: "Hassan Bakkali", ppr: "FTP-18492", doctor: "Dr. El Fassi", speciality: "Cardiologie", date: "2026-06-12", time: "10:00", docs: 3, acts: 3 },
    { id: 2, patient: "Fatima Zahra Ouali", ppr: "FTP-18493", doctor: "Dr. El Fassi", speciality: "Cardiologie", date: "2026-09-01", time: "09:15", docs: 1, acts: 2 },
    { id: 3, patient: "Leila Mansouri", ppr: "FTP-18491", doctor: "Dr. Cherkaoui", speciality: "Dermatologie", date: "2026-08-20", time: "14:30", docs: 2, acts: 1 },
    { id: 4, patient: "Leila Mansouri", ppr: "FTP-18491", doctor: "Dr. El Fassi", speciality: "Cardiologie", date: "2026-06-15", time: "10:00", docs: 1, acts: 1 },
    { id: 5, patient: "Leila Mansouri", ppr: "FTP-18491", doctor: "Dr. Cherkaoui", speciality: "Dermatologie", date: "2026-09-01", time: "09:00", docs: 0, acts: 0, cancelled: true }
  ],
  consumables: [
    { id: 1, ref: "SERG-5ML", category: "Consommable", name: "Seringue stérile 5 ml", baseQty: 100, consumed: 60, unit: "Unité Hay Riad - Rabat" },
    { id: 2, ref: "GANT-L100", category: "Consommable", name: "Gants latex taille L (boîte 100)", baseQty: 150, consumed: 30, unit: "Unité Hay Riad - Rabat" },
    { id: 3, ref: "COMP-1010", category: "Consommable", name: "Compresses stériles 10 x 10 cm", baseQty: 200, consumed: 115, unit: "Unité Hay Riad - Rabat" },
    { id: 4, ref: "SERG-5ML", category: "Consommable", name: "Seringue stérile 5 ml", baseQty: 80, consumed: 25, unit: "Unité Maarif - Casablanca" },
    { id: 5, ref: "GANT-L100", category: "Consommable", name: "Gants latex taille L (boîte 100)", baseQty: 120, consumed: 30, unit: "Unité Maarif - Casablanca" },
    { id: 6, ref: "COMP-1010", category: "Consommable", name: "Compresses stériles 10 x 10 cm", baseQty: 100, consumed: 40, unit: "Unité Maarif - Casablanca" }
  ],
  equipment: [
    { id: 1, ref: "LIT-STD-01", category: "Mobilier médical", name: "Lit médical standard", qty: 6, inService: 5, maintenance: 1, status: "MAINTENANCE", unit: "Unité Hay Riad - Rabat" },
    { id: 2, ref: "ECG-PORT-02", category: "Diagnostic", name: "Électrocardiographe portable", qty: 2, inService: 2, maintenance: 0, status: "OK", unit: "Unité Hay Riad - Rabat" },
    { id: 3, ref: "AUTO-ST-04", category: "Stérilisation", name: "Autoclave de table", qty: 1, inService: 1, maintenance: 0, status: "OK", unit: "Unité Maarif - Casablanca" }
  ],
  availabilities: [
    { id: 1, doctor: "Dr. El Fassi", day: "Lundi", start: "08:00", end: "18:00", month: "2026-09", status: "AVAILABLE" },
    { id: 2, doctor: "Dr. El Fassi", day: "Mercredi", start: "14:00", end: "18:00", month: "2026-09", status: "AVAILABLE" },
    { id: 3, doctor: "Dr. Cherkaoui", day: "Mardi", start: "08:00", end: "18:00", month: "2026-09", status: "AVAILABLE" },
    { id: 4, doctor: "Dr. Idrissi", day: "Jeudi", start: "09:00", end: "12:30", month: "2026-09", status: "UNAVAILABLE" },
    { id: 5, doctor: "Dr. Cherkaoui", day: "Vendredi", start: "09:00", end: "12:00", month: "2026-10", status: "AVAILABLE" },
    { id: 6, doctor: "Dr. Idrissi", day: "Lundi", start: "14:00", end: "17:00", month: "2026-10", status: "AVAILABLE" },
    { id: 7, doctor: "Dr. El Fassi", day: "Mardi", start: "09:00", end: "13:00", month: "2026-10", status: "AVAILABLE" },
    { id: 8, doctor: "Dr. El Fassi", day: "Jeudi", start: "14:00", end: "18:00", month: "2026-10", status: "AVAILABLE" },
    { id: 9, doctor: "Dr. El Fassi", day: "Vendredi", start: "08:00", end: "12:00", month: "2026-11", status: "AVAILABLE" }
  ],
  invoices: [],
  notes: [
    { id: 1, patient: "Amal Khalil", appointment: "04/09 14:00", content: "Contrôle pédiatrique. Courbe de croissance normale.", locked: true },
    { id: 2, patient: "Karim Benali", appointment: "08/09 11:00", content: "Lésion cutanée à surveiller. Crème prescrite.", locked: false },
    { id: 3, patient: "Leila Mansouri", appointment: "15/06/2026 10:00", content: "Bilan cardiaque. Tension stable, aucun signe d’alerte.", locked: true },
    { id: 4, patient: "Leila Mansouri", appointment: "20/08/2026 14:30", content: "Contrôle dermatologique. Évolution favorable, poursuite du traitement.", locked: true }
  ]
};

/* compat for other role pages */
window.KC_DATA.departments = window.KC_DATA.units;
