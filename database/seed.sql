-- ============================================================
-- Monpsy Africa — Données de démonstration (Seed)
-- Ces données sont fictives et servent à tester le site.
-- ============================================================

PRAGMA foreign_keys = ON;

-- ============================================================
-- PAYS
-- ============================================================

INSERT OR IGNORE INTO countries (code, name, currency, phone_code) VALUES
('CI', 'Côte d''Ivoire', 'XOF', '+225'),
('SN', 'Sénégal', 'XOF', '+221'),
('CM', 'Cameroun', 'XAF', '+237'),
('BJ', 'Bénin', 'XOF', '+229'),
('ML', 'Mali', 'XOF', '+223'),
('TG', 'Togo', 'XOF', '+228');

-- ============================================================
-- VILLES
-- ============================================================

INSERT OR IGNORE INTO cities (country_id, name) VALUES
((SELECT id FROM countries WHERE code = 'CI'), 'Abidjan'),
((SELECT id FROM countries WHERE code = 'SN'), 'Dakar'),
((SELECT id FROM countries WHERE code = 'CM'), 'Douala'),
((SELECT id FROM countries WHERE code = 'BJ'), 'Cotonou'),
((SELECT id FROM countries WHERE code = 'ML'), 'Bamako'),
((SELECT id FROM countries WHERE code = 'TG'), 'Lomé');

-- ============================================================
-- LANGUES
-- ============================================================

INSERT OR IGNORE INTO languages (code, name, native_name) VALUES
('fr', 'Français', 'Français'),
('en', 'Anglais', 'English'),
('wo', 'Wolof', 'Wolof'),
('di', 'Dioula', 'Dioula'),
('fon', 'Fon', 'Fɔngbè'),
('bm', 'Bambara', 'Bamanankan');

-- ============================================================
-- SPÉCIALITÉS
-- ============================================================

INSERT OR IGNORE INTO specialties (slug, name, description, icon) VALUES
('anxiete', 'Stress et anxiété', 'Accompagnement pour l''anxiété, le stress et les phobies', 'waves'),
('tristesse', 'Tristesse', 'Soutien pour la dépression et les moments difficiles', 'rain'),
('famille', 'Difficultés familiales', 'Accompagnement des relations familiales et parentales', 'users'),
('couple', 'Problèmes de couple', 'Thérapie de couple et communication relationnelle', 'heart'),
('travail', 'Épuisement professionnel', 'Burn-out, stress au travail et carrière', 'sun'),
('ado', 'Adolescence', 'Accompagnement des adolescents et de leur famille', 'sprout'),
('deuil', 'Deuil et épreuves', 'Accompagnement dans les moments de perte et de transition', 'leaf');

-- ============================================================
-- MODES DE CONSULTATION
-- ============================================================

INSERT OR IGNORE INTO consultation_modes (slug, name, description) VALUES
('visio', 'Visioconférence', 'Consultation par visioconférence sécurisée'),
('audio', 'Audio', 'Consultation par appel audio'),
('whatsapp', 'WhatsApp', 'Échange par messages WhatsApp'),
('in_person', 'En personne', 'Consultation en cabinet');

-- ============================================================
-- UTILISATEURS (Psychologues)
-- ============================================================

-- Note : Les mots de passe sont hashés (bcrypt). Pour la démo, utiliser 'demo123'
-- En production, utiliser un vrai hash bcrypt

INSERT OR IGNORE INTO users (email, password_hash, first_name, last_name, phone, whatsapp, city, country, preferred_lang, role, is_active, email_verified) VALUES
('amina.kone@monpsy.africa', '$2b$10$demo_hash_for_amina', 'Aminata', 'Koné', '+2250701020304', '+2250701020304', 'Abidjan', 'CI', 'fr', 'psychologist', 1, 1),
('cheikh.ndiaye@monpsy.africa', '$2b$10$demo_hash_for_cheikh', 'Cheikh', 'Ndiaye', '+221771234567', '+221771234567', 'Dakar', 'SN', 'fr', 'psychologist', 1, 1),
('estelle.mballa@monpsy.africa', '$2b$10$demo_hash_for_estelle', 'Estelle', 'Mballa', '+237690123456', '+237690123456', 'Douala', 'CM', 'fr', 'psychologist', 1, 1),
('senami.hounkpatin@monpsy.africa', '$2b$10$demo_hash_for_senami', 'Sènami', 'Hounkpatin', '+22997012345', '+22997012345', 'Cotonou', 'BJ', 'fr', 'psychologist', 1, 1),
('oumar.traore@monpsy.africa', '$2b$10$demo_hash_for_oumar', 'Oumar', 'Traoré', '+22370012345', '+22370012345', 'Bamako', 'ML', 'fr', 'psychologist', 1, 1),
('akossiwa.mensah@monpsy.africa', '$2b$10$demo_hash_for_akossiwa', 'Akossiwa', 'Mensah', '+22890012345', '+22890012345', 'Lomé', 'TG', 'fr', 'psychologist', 1, 1);

-- ============================================================
-- PSYCHOLOGUES
-- ============================================================

INSERT OR IGNORE INTO psychologists (user_id, license_number, display_name, title, bio, qualification, years_experience, photo_url, is_verified, is_available, rating_avg, rating_count) VALUES
((SELECT id FROM users WHERE email = 'amina.kone@monpsy.africa'), 'PSY-CI-2024-001', 'Aminata Koné', 'Psychologue clinicienne', 'Aminata propose un espace d''écoute pour comprendre l''anxiété, la tristesse et les difficultés liées à l''estime de soi.', 'Master en psychologie clinique', 9, 'assets/amina.webp', 1, 1, 4.8, 127),
((SELECT id FROM users WHERE email = 'cheikh.ndiaye@monpsy.africa'), 'PSY-SN-2024-002', 'Cheikh Ndiaye', 'Psychologue du travail', 'Cheikh accompagne les personnes qui traversent une période de stress professionnel, d''épuisement ou de transition de carrière.', 'Master en psychologie du travail', 7, 'assets/karim.webp', 1, 1, 4.6, 89),
((SELECT id FROM users WHERE email = 'estelle.mballa@monpsy.africa'), 'PSY-CM-2024-003', 'Estelle Mballa', 'Psychologue clinicienne', 'Estelle accompagne les adultes et les couples dans les moments de transition, de perte et de difficulté relationnelle.', 'Master en psychologie clinique', 12, 'assets/nadia.webp', 1, 1, 4.9, 156),
((SELECT id FROM users WHERE email = 'senami.hounkpatin@monpsy.africa'), 'PSY-BJ-2024-004', 'Sènami Hounkpatin', 'Psychologue enfants et ados', 'Sènami accompagne les jeunes et leurs familles face aux difficultés scolaires, relationnelles et émotionnelles.', 'Master en psychologie de l''enfant', 6, 'assets/senami.webp', 1, 1, 4.7, 98),
((SELECT id FROM users WHERE email = 'oumar.traore@monpsy.africa'), 'PSY-ML-2024-005', 'Oumar Traoré', 'Psychothérapeute', 'Oumar propose un accompagnement centré sur l''écoute des personnes confrontées à une perte ou à une période difficile.', 'Formation en psychothérapie', 10, 'assets/oumar.webp', 1, 1, 4.5, 76),
((SELECT id FROM users WHERE email = 'akossiwa.mensah@monpsy.africa'), 'PSY-TG-2024-006', 'Akossiwa Mensah', 'Psychologue clinicienne', 'Akossiwa accompagne les adultes qui souhaitent mieux comprendre leur stress et retrouver confiance en eux.', 'Master en psychologie clinique', 5, 'assets/akossiwa.webp', 1, 1, 4.4, 64);

-- ============================================================
-- LANGUES DES PSYCHOLOGUES
-- ============================================================

INSERT OR IGNORE INTO psychologist_languages (psychologist_id, language_id) VALUES
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), (SELECT id FROM languages WHERE code = 'fr')),
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), (SELECT id FROM languages WHERE code = 'di')),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), (SELECT id FROM languages WHERE code = 'fr')),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), (SELECT id FROM languages WHERE code = 'wo')),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), (SELECT id FROM languages WHERE code = 'fr')),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), (SELECT id FROM languages WHERE code = 'en')),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), (SELECT id FROM languages WHERE code = 'fr')),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), (SELECT id FROM languages WHERE code = 'fon')),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), (SELECT id FROM languages WHERE code = 'fr')),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), (SELECT id FROM languages WHERE code = 'bm')),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), (SELECT id FROM languages WHERE code = 'fr')),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), (SELECT id FROM languages WHERE code = 'en'));

-- ============================================================
-- SPÉCIALITÉS DES PSYCHOLOGUES
-- ============================================================

INSERT OR IGNORE INTO psychologist_specialties (psychologist_id, specialty_id) VALUES
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), (SELECT id FROM specialties WHERE slug = 'anxiete')),
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), (SELECT id FROM specialties WHERE slug = 'tristesse')),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), (SELECT id FROM specialties WHERE slug = 'travail')),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), (SELECT id FROM specialties WHERE slug = 'anxiete')),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), (SELECT id FROM specialties WHERE slug = 'couple')),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), (SELECT id FROM specialties WHERE slug = 'famille')),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), (SELECT id FROM specialties WHERE slug = 'deuil')),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), (SELECT id FROM specialties WHERE slug = 'ado')),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), (SELECT id FROM specialties WHERE slug = 'couple')),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), (SELECT id FROM specialties WHERE slug = 'famille')),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), (SELECT id FROM specialties WHERE slug = 'tristesse')),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), (SELECT id FROM specialties WHERE slug = 'deuil')),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), (SELECT id FROM specialties WHERE slug = 'anxiete')),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), (SELECT id FROM specialties WHERE slug = 'travail'));

-- ============================================================
-- MODES DE CONSULTATION DES PSYCHOLOGUES
-- ============================================================

INSERT OR IGNORE INTO psychologist_modes (psychologist_id, mode_id) VALUES
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), (SELECT id FROM consultation_modes WHERE slug = 'visio')),
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), (SELECT id FROM consultation_modes WHERE slug = 'whatsapp')),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), (SELECT id FROM consultation_modes WHERE slug = 'visio')),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), (SELECT id FROM consultation_modes WHERE slug = 'audio')),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), (SELECT id FROM consultation_modes WHERE slug = 'visio')),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), (SELECT id FROM consultation_modes WHERE slug = 'visio')),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), (SELECT id FROM consultation_modes WHERE slug = 'whatsapp')),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), (SELECT id FROM consultation_modes WHERE slug = 'audio')),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), (SELECT id FROM consultation_modes WHERE slug = 'whatsapp')),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), (SELECT id FROM consultation_modes WHERE slug = 'visio')),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), (SELECT id FROM consultation_modes WHERE slug = 'audio'));

-- ============================================================
-- TARIFS
-- ============================================================

INSERT OR IGNORE INTO pricing (psychologist_id, session_type, duration_min, price_xof) VALUES
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), 'individual', 45, 12000),
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), 'first_call', 15, 0),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 'individual', 45, 15000),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 'first_call', 15, 0),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), 'individual', 45, 18000),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), 'couple', 60, 25000),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), 'first_call', 15, 0),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 'individual', 45, 10000),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 'family', 60, 15000),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 'first_call', 15, 0),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), 'individual', 45, 9000),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), 'first_call', 15, 0),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), 'individual', 45, 14000),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), 'first_call', 15, 0);

-- ============================================================
-- DISPONIBILITÉS (exemple : lundi-vendredi 9h-18h)
-- ============================================================

INSERT OR IGNORE INTO availabilities (psychologist_id, day_of_week, start_time, end_time) VALUES
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), 1, '09:00', '18:00'),
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), 2, '09:00', '18:00'),
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), 3, '09:00', '18:00'),
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), 4, '09:00', '18:00'),
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), 5, '09:00', '18:00'),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 1, '10:00', '19:00'),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 2, '10:00', '19:00'),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 3, '10:00', '19:00'),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 4, '10:00', '19:00'),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 5, '10:00', '19:00'),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), 1, '08:00', '17:00'),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), 2, '08:00', '17:00'),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), 3, '08:00', '17:00'),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), 4, '08:00', '17:00'),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), 5, '08:00', '17:00'),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 1, '09:00', '17:00'),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 2, '09:00', '17:00'),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 3, '09:00', '17:00'),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 4, '09:00', '17:00'),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 5, '09:00', '17:00'),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), 1, '14:00', '20:00'),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), 2, '14:00', '20:00'),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), 3, '14:00', '20:00'),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), 4, '14:00', '20:00'),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), 5, '14:00', '20:00'),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), 1, '09:00', '18:00'),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), 2, '09:00', '18:00'),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), 3, '09:00', '18:00'),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), 4, '09:00', '18:00'),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), 5, '09:00', '18:00');

-- ============================================================
-- GROUPES DE PAROLE
-- ============================================================

INSERT OR IGNORE INTO support_groups (psychologist_id, title, description, specialty_id, max_participants, min_participants, session_duration_min, total_sessions, price_xof, is_recurring, is_active) VALUES
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), 'Apprivoiser son anxiété', 'Partagez votre vécu et explorez des repères pour mieux comprendre l''anxiété au quotidien.', (SELECT id FROM specialties WHERE slug = 'anxiete'), 10, 6, 90, 6, 3000, 1, 1),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 'Jeunes mamans : on en parle', 'Un espace pour parler des changements et des émotions qui accompagnent l''arrivée d''un enfant.', (SELECT id FROM specialties WHERE slug = 'famille'), 10, 6, 90, 1, 2000, 0, 1),
((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), 'Traverser un deuil', 'Un petit groupe pour mettre des mots sur la perte, dans le respect du rythme de chacun.', (SELECT id FROM specialties WHERE slug = 'deuil'), 10, 6, 90, 8, 3000, 1, 1),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 'Équilibre travail et vie perso', 'Échangez sur la charge mentale et sur les limites qui rendent votre quotidien plus soutenable.', (SELECT id FROM specialties WHERE slug = 'travail'), 10, 6, 75, 4, 3000, 1, 1),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 'Parents d''ados : se comprendre', 'Partagez vos questions et découvrez de nouvelles façons de dialoguer avec votre adolescent.', (SELECT id FROM specialties WHERE slug = 'ado'), 10, 6, 90, 4, 2500, 1, 1),
((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), 'Retrouver confiance en soi', 'Écoutez d''autres expériences et identifiez ce qui vous aide à retrouver confiance.', (SELECT id FROM specialties WHERE slug = 'anxiete'), 10, 6, 90, 6, 2500, 1, 1);

-- ============================================================
-- SESSIONS DE GROUPES (exemple pour le premier groupe)
-- ============================================================

INSERT OR IGNORE INTO group_sessions (group_id, session_number, scheduled_at, duration_min, status) VALUES
((SELECT id FROM support_groups WHERE title = 'Apprivoiser son anxiété'), 1, datetime('now', '+2 days', '19:00'), 90, 'scheduled'),
((SELECT id FROM support_groups WHERE title = 'Apprivoiser son anxiété'), 2, datetime('now', '+9 days', '19:00'), 90, 'scheduled'),
((SELECT id FROM support_groups WHERE title = 'Apprivoiser son anxiété'), 3, datetime('now', '+16 days', '19:00'), 90, 'scheduled'),
((SELECT id FROM support_groups WHERE title = 'Apprivoiser son anxiété'), 4, datetime('now', '+23 days', '19:00'), 90, 'scheduled'),
((SELECT id FROM support_groups WHERE title = 'Apprivoiser son anxiété'), 5, datetime('now', '+30 days', '19:00'), 90, 'scheduled'),
((SELECT id FROM support_groups WHERE title = 'Apprivoiser son anxiété'), 6, datetime('now', '+37 days', '19:00'), 90, 'scheduled');

-- ============================================================
-- FORMATIONS
-- ============================================================

INSERT OR IGNORE INTO courses (psychologist_id, title, description, category, duration, format, price_xof, max_participants, start_date, certificate, is_active) VALUES
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 'Premiers secours en santé mentale', 'Apprendre à reconnaître la détresse et à orienter vers les ressources appropriées.', 'Prévention', '2 jours, en ligne', 'online', 25000, 30, '2027-01-12', 1, 1),
((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 'Gérer le stress au travail', 'Techniques pratiques pour gérer le stress professionnel et prévenir l''épuisement.', 'Travail', 'Atelier de 3 h', 'online', 12000, 25, '2027-01-21', 1, 1),
((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 'Parentalité positive', 'Approches bienveillantes pour accompagner vos enfants au quotidien.', 'Parentalité', '4 semaines, 1 soir par semaine', 'online', 15000, 20, '2027-02-02', 1, 1),
((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), 'Écoute active pour relais communautaires', 'Former des relais communautaires à l''écoute et à l''orientation.', 'Communication', '3 jours, en ligne', 'online', 30000, 15, '2027-02-16', 1, 1);

-- ============================================================
-- ARTICLES
-- ============================================================

INSERT OR IGNORE INTO articles (psychologist_id, title, slug, excerpt, content, category, cover_image, author_name, reading_time, is_published, published_at) VALUES
((SELECT id FROM psychologists WHERE display_name = 'Aminata Koné'), 'Anxiété : quand faut-il consulter ?', 'anxiete-quand-consulter', 'Les signes qui montrent que le stress du quotidien devient autre chose.', 'Tout le monde peut ressentir du stress. L''anxiété devient préoccupante quand elle dure, envahit les journées ou empêche de dormir, de travailler et de profiter de ses proches.

Parmi les signaux qui méritent votre attention : des inquiétudes constantes, un cœur qui s''emballe, des douleurs récurrentes ou l''évitement de situations ordinaires.

Si ces signes vous préoccupent ou perturbent votre quotidien, parlez-en à un professionnel de santé. Un premier échange peut aider à définir la suite.', 'Anxiété', 'assets/journal.webp', 'Aminata Koné', 4, 1, datetime('now', '-9 days')),

((SELECT id FROM psychologists WHERE display_name = 'Estelle Mballa'), 'Parler de santé mentale en famille', 'parler-sante-mentale-famille', 'Des mots simples pour être entendu, sans tabou ni jugement.', 'Dans certaines familles, parler de ce que l''on ressent peut sembler plus difficile que parler de sa santé physique. Nommer ce que l''on vit peut ouvrir la discussion.

Choisissez un moment calme. Essayez de dire ce que vous traversez à la première personne : « Je me sens épuisé en ce moment ».

Écoutez sans corriger ni minimiser. Si la conversation est difficile, un professionnel peut accompagner la famille.', 'Famille', 'assets/circle.webp', 'Estelle Mballa', 5, 1, datetime('now', '-16 days')),

((SELECT id FROM psychologists WHERE display_name = 'Oumar Traoré'), 'Comment se passe une téléconsultation ?', 'teleconsultation-guide', 'Matériel, confidentialité et déroulé d''une première séance.', 'Vous aurez besoin d''un téléphone ou d''un ordinateur et d''une connexion adaptée. Demandez à votre psychologue quels modes de consultation sont possibles.

Installez-vous dans un endroit où vous pouvez parler librement. Le psychologue se présente puis vous invite à dire ce qui vous amène.

Vous pouvez poser vos questions sur la durée, la confidentialité et les modalités de suivi.', 'Pratique', 'assets/learn.webp', 'Oumar Traoré', 3, 1, datetime('now', '-23 days')),

((SELECT id FROM psychologists WHERE display_name = 'Cheikh Ndiaye'), 'Burn-out : reconnaître l''épuisement professionnel', 'burn-out-reconnaitre', 'Fatigue, détachement, perte d''efficacité : des signaux à prendre au sérieux.', 'L''épuisement professionnel peut s''installer progressivement quand la charge de travail dépasse les ressources dont on dispose.

Une fatigue persistante, une prise de distance ou une perte d''efficacité peuvent inviter à faire le point.

Si ces difficultés affectent votre quotidien, vous pouvez en parler à votre médecin ou à un psychologue.', 'Travail', 'assets/learn.webp', 'Cheikh Ndiaye', 5, 1, datetime('now', '-31 days')),

((SELECT id FROM psychologists WHERE display_name = 'Sènami Hounkpatin'), 'Accompagner un enfant qui traverse un deuil', 'enfant-deuil-accompagner', 'Comment parler de la mort à un enfant, selon son âge.', 'Chaque enfant vit une perte à sa façon. Certains se replient, d''autres ont besoin de poser plusieurs fois les mêmes questions.

Utilisez des mots simples et adaptés à son âge. Proposez-lui, sans insister, de s''exprimer à travers le jeu ou le dessin.

Gardez autant que possible des repères familiers. Si sa détresse vous inquiète, demandez conseil à un professionnel.', 'Parentalité', 'assets/circle.webp', 'Sènami Hounkpatin', 6, 1, datetime('now', '-40 days')),

((SELECT id FROM psychologists WHERE display_name = 'Akossiwa Mensah'), 'Mieux dormir : cinq habitudes simples', 'mieux-dormir-habitudes', 'Des gestes concrets pour préparer des nuits plus sereines.', 'Essayez de garder des heures régulières de coucher et de lever, même le week-end.

Éloigner le téléphone avant le coucher, limiter la caféine dans l''après-midi et garder la chambre calme et fraîche sont des pistes à explorer.

Si vos difficultés de sommeil durent ou s''accompagnent d''angoisse, parlez-en à un professionnel.', 'Bien-être', 'assets/journal.webp', 'Akossiwa Mensah', 4, 1, datetime('now', '-47 days'));

-- ============================================================
-- FAQ
-- ============================================================

INSERT OR IGNORE INTO faqs (question, answer, category, order_index, is_active) VALUES
('Comment se passe une consultation en ligne ?', 'Pour cette démonstration, vous pouvez choisir un créneau fictif. Dans le parcours envisagé, les modalités de connexion sont communiquées avant le rendez-vous. Selon le profil, un échange en audio ou sur WhatsApp peut être proposé.', 'Consultation', 1, 1),
('Comment fonctionne un groupe de parole ?', 'Les groupes réunissent de 6 à 10 personnes en visio, avec un psychologue. Vous pouvez choisir de parler ou simplement d''écouter.', 'Groupes', 2, 1),
('Mes échanges sont-ils confidentiels ?', 'La confidentialité et le secret professionnel font partie des engagements du projet. Ce prototype ne transmet ni ne conserve les informations saisies.', 'Confidentialité', 3, 1),
('Puis-je annuler mon inscription ?', 'Aucune inscription réelle n''est effectuée ici. La maquette prévoit une annulation gratuite jusqu''à 24 h avant une séance ou un groupe, et 7 jours avant une formation.', 'Annulation', 4, 1),
('Puis-je consulter dans ma langue ?', 'Le catalogue de démonstration permet de filtrer notamment par français, anglais, wolof, dioula, fon et bambara.', 'Langues', 5, 1);

-- ============================================================
-- PARAMÈTRES DU SITE
-- ============================================================

INSERT OR IGNORE INTO settings (key, value, description) VALUES
('site_name', 'Monpsy Africa', 'Nom du site'),
('site_tagline', 'La santé mentale, plus proche de vous', 'Slogan du site'),
('contact_email', 'contact@monpsy.africa', 'Email de contact'),
('currency', 'XOF', 'Devise par défaut'),
('default_language', 'fr', 'Langue par défaut'),
('first_call_duration', '15', 'Durée du premier appel en minutes'),
('first_call_free', 'true', 'Premier appel gratuit'),
('group_min_participants', '6', 'Nombre minimum de participants pour un groupe'),
('group_max_participants', '10', 'Nombre maximum de participants pour un groupe'),
('cancellation_hours_consultation', '24', 'Heures avant annulation gratuite pour consultation'),
('cancellation_days_course', '7', 'Jours avant annulation gratuite pour formation'),
('is_demo_mode', 'true', 'Mode démonstration (pas de vraies transactions)');

-- ============================================================
-- DONNÉES DE TEST (optionnel)
-- ============================================================

-- Utilisateur patient de test
INSERT OR IGNORE INTO users (email, password_hash, first_name, last_name, phone, whatsapp, city, country, preferred_lang, role, is_active, email_verified) VALUES
('patient.demo@monpsy.africa', '$2b$10$demo_hash_for_patient', 'Patient', 'Démo', '+2250700000000', '+2250700000000', 'Abidjan', 'CI', 'fr', 'patient', 1, 1);

-- Notification de test
INSERT OR IGNORE INTO notifications (user_id, type, title, message, is_read) VALUES
((SELECT id FROM users WHERE email = 'patient.demo@monpsy.africa'), 'system', 'Bienvenue sur Monpsy Africa', 'Votre compte de démonstration a été créé. Explorez les psychologues et les groupes de parole.', 0);
