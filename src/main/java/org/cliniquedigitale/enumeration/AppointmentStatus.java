package org.cliniquedigitale.enumeration;

public enum AppointmentStatus {
    // NOTE: stored as ORDINAL in the DB. New values MUST be appended to keep
    // existing rows valid (PLANNED=0, DONE=1, CANCELLED=2, CONFIRMED=3).
    PLANNED,
    DONE,
    CANCELLED,
    CONFIRMED
}