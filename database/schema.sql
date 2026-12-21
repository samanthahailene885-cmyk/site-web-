-- ============================================================
-- Monpsy Africa — Schéma de base de données
-- Version : 1.0
-- Moteur : SQLite 3 (compatible PostgreSQL/MySQL avec adaptations)
-- ============================================================

PRAGMA foreign_keys = ON;
PRAGMA journal_mode = WAL;

-- ============================================================
-- 1. UTILISATEURS & AUTHENTIFICATION
-- ============================================================

CREATE TABLE IF NOT EXISTS users (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    email           TEXT    NOT NULL UNIQUE,
    password_hash   TEXT    NOT NULL,
    first_name      TEXT    NOT NULL,
    last_name       TEXT    NOT NULL,
    phone           TEXT,
    whatsapp        TEXT,
    city            TEXT,
    country         TEXT,
    preferred_lang  TEXT    DEFAULT 'fr',
    role            TEXT    NOT NULL DEFAULT 'patient'
                    CHECK (role IN ('patient', 'psychologist', 'admin', 'partner')),
    is_active       INTEGER NOT NULL DEFAULT 1,
    email_verified  INTEGER NOT NULL DEFAULT 0,
    phone_verified  INTEGER NOT NULL DEFAULT 0,
    created_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    updated_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    last_login_at   TEXT,
    deleted_at      TEXT
);

CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_role ON users(role);
CREATE INDEX IF NOT EXISTS idx_users_phone ON users(phone);
CREATE INDEX IF NOT EXISTS idx_users_country ON users(country);

-- ============================================================
-- 2. PSYCHOLOGUES / THÉRAPEUTES
-- ============================================================

CREATE TABLE IF NOT EXISTS psychologists (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id         INTEGER NOT NULL UNIQUE,
    license_number  TEXT    UNIQUE,
    display_name    TEXT    NOT NULL,
    title           TEXT    NOT NULL,
    bio             TEXT,
    qualification   TEXT,
    years_experience INTEGER DEFAULT 0,
    photo_url       TEXT,
    is_verified     INTEGER NOT NULL DEFAULT 0,
    is_available    INTEGER NOT NULL DEFAULT 1,
    rating_avg      REAL    DEFAULT 0.0,
    rating_count    INTEGER DEFAULT 0,
    created_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    updated_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_psychologists_user ON psychologists(user_id);
CREATE INDEX IF NOT EXISTS idx_psychologists_verified ON psychologists(is_verified);
CREATE INDEX IF NOT EXISTS idx_psychologists_available ON psychologists(is_available);

-- ============================================================
-- 3. PAYS & VILLES
-- ============================================================

CREATE TABLE IF NOT EXISTS countries (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    code        TEXT    NOT NULL UNIQUE,
    name        TEXT    NOT NULL,
    currency    TEXT    NOT NULL DEFAULT 'XOF',
    phone_code  TEXT,
    is_active   INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS cities (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    country_id  INTEGER NOT NULL,
    name        TEXT    NOT NULL,
    is_active   INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (country_id) REFERENCES countries(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_cities_country ON cities(country_id);

-- ============================================================
-- 4. LANGUES
-- ============================================================

CREATE TABLE IF NOT EXISTS languages (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    code        TEXT    NOT NULL UNIQUE,
    name        TEXT    NOT NULL,
    native_name TEXT
);

CREATE TABLE IF NOT EXISTS psychologist_languages (
    psychologist_id INTEGER NOT NULL,
    language_id     INTEGER NOT NULL,
    PRIMARY KEY (psychologist_id, language_id),
    FOREIGN KEY (psychologist_id) REFERENCES psychologists(id) ON DELETE CASCADE,
    FOREIGN KEY (language_id) REFERENCES languages(id) ON DELETE CASCADE
);

-- ============================================================
-- 5. SPÉCIALITÉS / THÉMATIQUES
-- ============================================================

CREATE TABLE IF NOT EXISTS specialties (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    slug        TEXT    NOT NULL UNIQUE,
    name        TEXT    NOT NULL,
    description TEXT,
    icon        TEXT,
    is_active   INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS psychologist_specialties (
    psychologist_id INTEGER NOT NULL,
    specialty_id    INTEGER NOT NULL,
    PRIMARY KEY (psychologist_id, specialty_id),
    FOREIGN KEY (psychologist_id) REFERENCES psychologists(id) ON DELETE CASCADE,
    FOREIGN KEY (specialty_id) REFERENCES specialties(id) ON DELETE CASCADE
);

-- ============================================================
-- 6. MODES DE CONSULTATION
-- ============================================================

CREATE TABLE IF NOT EXISTS consultation_modes (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    slug        TEXT    NOT NULL UNIQUE,
    name        TEXT    NOT NULL,
    description TEXT
);

CREATE TABLE IF NOT EXISTS psychologist_modes (
    psychologist_id INTEGER NOT NULL,
    mode_id         INTEGER NOT NULL,
    PRIMARY KEY (psychologist_id, mode_id),
    FOREIGN KEY (psychologist_id) REFERENCES psychologists(id) ON DELETE CASCADE,
    FOREIGN KEY (mode_id) REFERENCES consultation_modes(id) ON DELETE CASCADE
);

-- ============================================================
-- 7. TARIFS & DISPONIBILITÉS
-- ============================================================

CREATE TABLE IF NOT EXISTS pricing (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    psychologist_id INTEGER NOT NULL,
    session_type    TEXT    NOT NULL
                    CHECK (session_type IN ('individual', 'couple', 'family', 'group', 'first_call')),
    duration_min    INTEGER NOT NULL DEFAULT 45,
    price_xof       INTEGER NOT NULL,
    currency        TEXT    NOT NULL DEFAULT 'XOF',
    is_active       INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (psychologist_id) REFERENCES psychologists(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_pricing_psychologist ON pricing(psychologist_id);

CREATE TABLE IF NOT EXISTS availabilities (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    psychologist_id INTEGER NOT NULL,
    day_of_week     INTEGER NOT NULL CHECK (day_of_week BETWEEN 0 AND 6),
    start_time      TEXT    NOT NULL,
    end_time        TEXT    NOT NULL,
    is_active       INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (psychologist_id) REFERENCES psychologists(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_availabilities_psychologist ON availabilities(psychologist_id);

-- ============================================================
-- 8. GROUPES DE PAROLE
-- ============================================================

CREATE TABLE IF NOT EXISTS support_groups (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    psychologist_id INTEGER NOT NULL,
    title           TEXT    NOT NULL,
    description     TEXT,
    specialty_id    INTEGER,
    max_participants INTEGER NOT NULL DEFAULT 10,
    min_participants INTEGER NOT NULL DEFAULT 6,
    session_duration_min INTEGER NOT NULL DEFAULT 90,
    total_sessions  INTEGER NOT NULL DEFAULT 6,
    price_xof       INTEGER NOT NULL DEFAULT 0,
    currency        TEXT    NOT NULL DEFAULT 'XOF',
    is_recurring    INTEGER NOT NULL DEFAULT 0,
    is_active       INTEGER NOT NULL DEFAULT 1,
    created_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (psychologist_id) REFERENCES psychologists(id) ON DELETE CASCADE,
    FOREIGN KEY (specialty_id) REFERENCES specialties(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_groups_psychologist ON support_groups(psychologist_id);
CREATE INDEX IF NOT EXISTS idx_groups_specialty ON support_groups(specialty_id);
CREATE INDEX IF NOT EXISTS idx_groups_active ON support_groups(is_active);

CREATE TABLE IF NOT EXISTS group_sessions (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    group_id        INTEGER NOT NULL,
    session_number  INTEGER NOT NULL,
    scheduled_at    TEXT    NOT NULL,
    duration_min    INTEGER NOT NULL DEFAULT 90,
    status          TEXT    NOT NULL DEFAULT 'scheduled'
                    CHECK (status IN ('scheduled', 'in_progress', 'completed', 'cancelled')),
    meeting_link    TEXT,
    notes           TEXT,
    FOREIGN KEY (group_id) REFERENCES support_groups(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_group_sessions_group ON group_sessions(group_id);
CREATE INDEX IF NOT EXISTS idx_group_sessions_date ON group_sessions(scheduled_at);

CREATE TABLE IF NOT EXISTS group_participants (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    group_id        INTEGER NOT NULL,
    user_id         INTEGER NOT NULL,
    session_id      INTEGER,
    status          TEXT    NOT NULL DEFAULT 'registered'
                    CHECK (status IN ('registered', 'confirmed', 'attended', 'cancelled', 'no_show')),
    registered_at   TEXT    NOT NULL DEFAULT (datetime('now')),
    payment_id      INTEGER,
    UNIQUE (group_id, user_id, session_id),
    FOREIGN KEY (group_id) REFERENCES support_groups(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (session_id) REFERENCES group_sessions(id) ON DELETE SET NULL,
    FOREIGN KEY (payment_id) REFERENCES payments(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_group_participants_group ON group_participants(group_id);
CREATE INDEX IF NOT EXISTS idx_group_participants_user ON group_participants(user_id);

-- ============================================================
-- 9. FORMATIONS / COURS
-- ============================================================

CREATE TABLE IF NOT EXISTS courses (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    psychologist_id INTEGER,
    title           TEXT    NOT NULL,
    description     TEXT,
    category        TEXT    NOT NULL,
    duration        TEXT    NOT NULL,
    format          TEXT    NOT NULL DEFAULT 'online'
                    CHECK (format IN ('online', 'in_person', 'hybrid')),
    price_xof       INTEGER NOT NULL DEFAULT 0,
    currency        TEXT    NOT NULL DEFAULT 'XOF',
    max_participants INTEGER,
    start_date      TEXT,
    end_date        TEXT,
    certificate     INTEGER NOT NULL DEFAULT 0,
    is_active       INTEGER NOT NULL DEFAULT 1,
    created_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (psychologist_id) REFERENCES psychologists(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_courses_category ON courses(category);
CREATE INDEX IF NOT EXISTS idx_courses_active ON courses(is_active);
CREATE INDEX IF NOT EXISTS idx_courses_psychologist ON courses(psychologist_id);

CREATE TABLE IF NOT EXISTS course_enrollments (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    course_id       INTEGER NOT NULL,
    user_id         INTEGER NOT NULL,
    status          TEXT    NOT NULL DEFAULT 'enrolled'
                    CHECK (status IN ('enrolled', 'in_progress', 'completed', 'dropped', 'refunded')),
    enrolled_at     TEXT    NOT NULL DEFAULT (datetime('now')),
    completed_at    TEXT,
    certificate_url TEXT,
    payment_id      INTEGER,
    UNIQUE (course_id, user_id),
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (payment_id) REFERENCES payments(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_enrollments_course ON course_enrollments(course_id);
CREATE INDEX IF NOT EXISTS idx_enrollments_user ON course_enrollments(user_id);

-- ============================================================
-- 10. ARTICLES / BLOG
-- ============================================================

CREATE TABLE IF NOT EXISTS articles (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    psychologist_id INTEGER,
    title           TEXT    NOT NULL,
    slug            TEXT    NOT NULL UNIQUE,
    excerpt         TEXT,
    content         TEXT    NOT NULL,
    category        TEXT    NOT NULL,
    cover_image     TEXT,
    author_name     TEXT    NOT NULL,
    reading_time    INTEGER DEFAULT 5,
    is_published    INTEGER NOT NULL DEFAULT 0,
    published_at    TEXT,
    created_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    updated_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (psychologist_id) REFERENCES psychologists(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_articles_slug ON articles(slug);
CREATE INDEX IF NOT EXISTS idx_articles_category ON articles(category);
CREATE INDEX IF NOT EXISTS idx_articles_published ON articles(is_published);
CREATE INDEX IF NOT EXISTS idx_articles_psychologist ON articles(psychologist_id);

-- ============================================================
-- 11. RENDEZ-VOUS / CONSULTATIONS
-- ============================================================

CREATE TABLE IF NOT EXISTS appointments (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    psychologist_id INTEGER NOT NULL,
    patient_id      INTEGER NOT NULL,
    appointment_type TEXT   NOT NULL
                    CHECK (appointment_type IN ('individual', 'couple', 'family', 'first_call', 'follow_up')),
    scheduled_at    TEXT    NOT NULL,
    duration_min    INTEGER NOT NULL DEFAULT 45,
    status          TEXT    NOT NULL DEFAULT 'pending'
                    CHECK (status IN ('pending', 'confirmed', 'in_progress', 'completed', 'cancelled', 'no_show', 'rescheduled')),
    meeting_link    TEXT,
    meeting_platform TEXT,
    notes           TEXT,
    cancellation_reason TEXT,
    cancelled_at    TEXT,
    created_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    updated_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (psychologist_id) REFERENCES psychologists(id) ON DELETE CASCADE,
    FOREIGN KEY (patient_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_appointments_psychologist ON appointments(psychologist_id);
CREATE INDEX IF NOT EXISTS idx_appointments_patient ON appointments(patient_id);
CREATE INDEX IF NOT EXISTS idx_appointments_date ON appointments(scheduled_at);
CREATE INDEX IF NOT EXISTS idx_appointments_status ON appointments(status);

-- ============================================================
-- 12. PAIEMENTS
-- ============================================================

CREATE TABLE IF NOT EXISTS payments (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id         INTEGER NOT NULL,
    reference       TEXT    NOT NULL UNIQUE,
    amount_xof      INTEGER NOT NULL,
    currency        TEXT    NOT NULL DEFAULT 'XOF',
    payment_method  TEXT    NOT NULL
                    CHECK (payment_method IN ('orange_money', 'wave', 'mtn_money', 'moov_money', 'card', 'cash')),
    status          TEXT    NOT NULL DEFAULT 'pending'
                    CHECK (status IN ('pending', 'processing', 'completed', 'failed', 'refunded', 'cancelled')),
    transaction_id  TEXT,
    description     TEXT,
    metadata        TEXT, -- JSON pour données supplémentaires
    paid_at         TEXT,
    created_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    updated_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_payments_user ON payments(user_id);
CREATE INDEX IF NOT EXISTS idx_payments_reference ON payments(reference);
CREATE INDEX IF NOT EXISTS idx_payments_status ON payments(status);
CREATE INDEX IF NOT EXISTS idx_payments_method ON payments(payment_method);

-- ============================================================
-- 13. FACTURES
-- ============================================================

CREATE TABLE IF NOT EXISTS invoices (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    payment_id      INTEGER NOT NULL UNIQUE,
    invoice_number  TEXT    NOT NULL UNIQUE,
    user_id         INTEGER NOT NULL,
    amount_xof      INTEGER NOT NULL,
    tax_xof         INTEGER DEFAULT 0,
    total_xof       INTEGER NOT NULL,
    currency        TEXT    NOT NULL DEFAULT 'XOF',
    status          TEXT    NOT NULL DEFAULT 'draft'
                    CHECK (status IN ('draft', 'issued', 'paid', 'cancelled', 'refunded')),
    issued_at       TEXT,
    due_date        TEXT,
    pdf_url         TEXT,
    created_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (payment_id) REFERENCES payments(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_invoices_payment ON invoices(payment_id);
CREATE INDEX IF NOT EXISTS idx_invoices_user ON invoices(user_id);
CREATE INDEX IF NOT EXISTS idx_invoices_number ON invoices(invoice_number);

-- ============================================================
-- 14. AVIS & NOTES
-- ============================================================

CREATE TABLE IF NOT EXISTS reviews (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    psychologist_id INTEGER NOT NULL,
    user_id         INTEGER NOT NULL,
    appointment_id  INTEGER,
    rating          INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment         TEXT,
    is_anonymous    INTEGER NOT NULL DEFAULT 0,
    is_published    INTEGER NOT NULL DEFAULT 0,
    created_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    updated_at      TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (psychologist_id) REFERENCES psychologists(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (appointment_id) REFERENCES appointments(id) ON DELETE SET NULL,
    UNIQUE (psychologist_id, user_id, appointment_id)
);

CREATE INDEX IF NOT EXISTS idx_reviews_psychologist ON reviews(psychologist_id);
CREATE INDEX IF NOT EXISTS idx_reviews_user ON reviews(user_id);
CREATE INDEX IF NOT EXISTS idx_reviews_rating ON reviews(rating);

-- ============================================================
-- 15. FAQ
-- ============================================================

CREATE TABLE IF NOT EXISTS faqs (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    question    TEXT    NOT NULL,
    answer      TEXT    NOT NULL,
    category    TEXT,
    order_index INTEGER DEFAULT 0,
    is_active   INTEGER NOT NULL DEFAULT 1,
    created_at  TEXT    NOT NULL DEFAULT (datetime('now')),
    updated_at  TEXT    NOT NULL DEFAULT (datetime('now'))
);

CREATE INDEX IF NOT EXISTS idx_faqs_category ON faqs(category);
CREATE INDEX IF NOT EXISTS idx_faqs_active ON faqs(is_active);

-- ============================================================
-- 16. CONTACT & NEWSLETTER
-- ============================================================

CREATE TABLE IF NOT EXISTS contact_messages (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    name        TEXT    NOT NULL,
    email       TEXT    NOT NULL,
    phone       TEXT,
    subject     TEXT    NOT NULL,
    message     TEXT    NOT NULL,
    status      TEXT    NOT NULL DEFAULT 'new'
                CHECK (status IN ('new', 'read', 'replied', 'archived')),
    created_at  TEXT    NOT NULL DEFAULT (datetime('now')),
    updated_at  TEXT    NOT NULL DEFAULT (datetime('now'))
);

CREATE INDEX IF NOT EXISTS idx_contact_status ON contact_messages(status);

CREATE TABLE IF NOT EXISTS newsletter_subscribers (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    email       TEXT    NOT NULL UNIQUE,
    first_name  TEXT,
    is_active   INTEGER NOT NULL DEFAULT 1,
    subscribed_at TEXT  NOT NULL DEFAULT (datetime('now')),
    unsubscribed_at TEXT
);

-- ============================================================
-- 17. NOTIFICATIONS
-- ============================================================

CREATE TABLE IF NOT EXISTS notifications (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id     INTEGER NOT NULL,
    type        TEXT    NOT NULL
                CHECK (type IN ('appointment_reminder', 'appointment_confirmed', 'appointment_cancelled',
                               'payment_received', 'payment_failed', 'group_reminder', 'course_update',
                               'new_message', 'system')),
    title       TEXT    NOT NULL,
    message     TEXT    NOT NULL,
    data        TEXT, -- JSON
    is_read     INTEGER NOT NULL DEFAULT 0,
    read_at     TEXT,
    created_at  TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_notifications_user ON notifications(user_id);
CREATE INDEX IF NOT EXISTS idx_notifications_read ON notifications(is_read);
CREATE INDEX IF NOT EXISTS idx_notifications_type ON notifications(type);

-- ============================================================
-- 18. SESSIONS & TOKENS (pour l'authentification)
-- ============================================================

CREATE TABLE IF NOT EXISTS sessions (
    id          TEXT    PRIMARY KEY,
    user_id     INTEGER NOT NULL,
    ip_address  TEXT,
    user_agent  TEXT,
    expires_at  TEXT    NOT NULL,
    created_at  TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_sessions_user ON sessions(user_id);
CREATE INDEX IF NOT EXISTS idx_sessions_expires ON sessions(expires_at);

CREATE TABLE IF NOT EXISTS password_resets (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id     INTEGER NOT NULL,
    token       TEXT    NOT NULL UNIQUE,
    expires_at  TEXT    NOT NULL,
    used_at     TEXT,
    created_at  TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_password_resets_token ON password_resets(token);
CREATE INDEX IF NOT EXISTS idx_password_resets_user ON password_resets(user_id);

-- ============================================================
-- 19. AUDIT LOG
-- ============================================================

CREATE TABLE IF NOT EXISTS audit_log (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id     INTEGER,
    action      TEXT    NOT NULL,
    entity_type TEXT    NOT NULL,
    entity_id   INTEGER,
    old_values  TEXT, -- JSON
    new_values  TEXT, -- JSON
    ip_address  TEXT,
    user_agent  TEXT,
    created_at  TEXT    NOT NULL DEFAULT (datetime('now')),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_audit_user ON audit_log(user_id);
CREATE INDEX IF NOT EXISTS idx_audit_entity ON audit_log(entity_type, entity_id);
CREATE INDEX IF NOT EXISTS idx_audit_action ON audit_log(action);
CREATE INDEX IF NOT EXISTS idx_audit_date ON audit_log(created_at);

-- ============================================================
-- 20. PARAMÈTRES DU SITE
-- ============================================================

CREATE TABLE IF NOT EXISTS settings (
    key         TEXT    PRIMARY KEY,
    value       TEXT    NOT NULL,
    description TEXT,
    updated_at  TEXT    NOT NULL DEFAULT (datetime('now'))
);

-- ============================================================
-- VUES UTILES
-- ============================================================

CREATE VIEW IF NOT EXISTS v_psychologist_profiles AS
SELECT
    p.id,
    p.display_name,
    p.title,
    p.bio,
    p.qualification,
    p.years_experience,
    p.photo_url,
    p.is_verified,
    p.is_available,
    p.rating_avg,
    p.rating_count,
    u.first_name,
    u.last_name,
    u.email,
    u.phone,
    u.whatsapp,
    u.city,
    u.country,
    c.name AS country_name,
    ci.name AS city_name
FROM psychologists p
JOIN users u ON p.user_id = u.id
LEFT JOIN countries c ON u.country = c.code
LEFT JOIN cities ci ON u.city = ci.name
WHERE u.is_active = 1 AND u.deleted_at IS NULL;

CREATE VIEW IF NOT EXISTS v_group_availability AS
SELECT
    sg.id,
    sg.title,
    sg.description,
    sg.max_participants,
    sg.min_participants,
    sg.session_duration_min,
    sg.total_sessions,
    sg.price_xof,
    sg.is_active,
    p.display_name AS psychologist_name,
    s.name AS specialty_name,
    COUNT(DISTINCT gp.user_id) AS current_participants,
    sg.max_participants - COUNT(DISTINCT gp.user_id) AS spots_left
FROM support_groups sg
JOIN psychologists p ON sg.psychologist_id = p.id
LEFT JOIN specialties s ON sg.specialty_id = s.id
LEFT JOIN group_participants gp ON sg.id = gp.group_id AND gp.status IN ('registered', 'confirmed')
WHERE sg.is_active = 1
GROUP BY sg.id;

CREATE VIEW IF NOT EXISTS v_appointment_stats AS
SELECT
    psychologist_id,
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS completed,
    SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled,
    SUM(CASE WHEN status = 'no_show' THEN 1 ELSE 0 END) AS no_shows,
    AVG(CASE WHEN status = 'completed' THEN duration_min END) AS avg_duration
FROM appointments
GROUP BY psychologist_id;

-- ============================================================
-- TRIGGERS
-- ============================================================

CREATE TRIGGER IF NOT EXISTS update_users_updated_at
AFTER UPDATE ON users
BEGIN
    UPDATE users SET updated_at = datetime('now') WHERE id = NEW.id;
END;

CREATE TRIGGER IF NOT EXISTS update_psychologists_updated_at
AFTER UPDATE ON psychologists
BEGIN
    UPDATE psychologists SET updated_at = datetime('now') WHERE id = NEW.id;
END;

CREATE TRIGGER IF NOT EXISTS update_articles_updated_at
AFTER UPDATE ON articles
BEGIN
    UPDATE articles SET updated_at = datetime('now') WHERE id = NEW.id;
END;

CREATE TRIGGER IF NOT EXISTS update_appointments_updated_at
AFTER UPDATE ON appointments
BEGIN
    UPDATE appointments SET updated_at = datetime('now') WHERE id = NEW.id;
END;

CREATE TRIGGER IF NOT EXISTS update_payments_updated_at
AFTER UPDATE ON payments
BEGIN
    UPDATE payments SET updated_at = datetime('now') WHERE id = NEW.id;
END;

CREATE TRIGGER IF NOT EXISTS update_reviews_updated_at
AFTER UPDATE ON reviews
BEGIN
    UPDATE reviews SET updated_at = datetime('now') WHERE id = NEW.id;
END;

CREATE TRIGGER IF NOT EXISTS update_faqs_updated_at
AFTER UPDATE ON faqs
BEGIN
    UPDATE faqs SET updated_at = datetime('now') WHERE id = NEW.id;
END;

CREATE TRIGGER IF NOT EXISTS update_contact_messages_updated_at
AFTER UPDATE ON contact_messages
BEGIN
    UPDATE contact_messages SET updated_at = datetime('now') WHERE id = NEW.id;
END;

CREATE TRIGGER IF NOT EXISTS update_settings_updated_at
AFTER UPDATE ON settings
BEGIN
    UPDATE settings SET updated_at = datetime('now') WHERE key = NEW.key;
END;
