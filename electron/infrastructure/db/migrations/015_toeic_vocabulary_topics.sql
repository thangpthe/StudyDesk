INSERT OR IGNORE INTO vocabulary_sources (id, name, url, license, attribution, version, imported_at)
VALUES ('skypedia-en-vi', 'Skypedia English–Vietnamese Dictionary', 'https://github.com/skypediacode/english-vietnamese-dictionary', 'CC BY-SA 4.0', 'Skypedia contributors', 'main', strftime('%s','now') * 1000);

INSERT OR IGNORE INTO vocabulary_topics (slug, name, sort_order) VALUES
('office-workplace', 'Office & Workplace', 1),
('meetings', 'Meetings', 2),
('recruitment-hr', 'Recruitment & HR', 3),
('finance-accounting', 'Finance & Accounting', 4),
('sales-marketing', 'Sales & Marketing', 5),
('shipping-logistics', 'Shipping & Logistics', 6),
('travel-tourism', 'Travel & Tourism', 7),
('hotel-accommodation', 'Hotel & Accommodation', 8),
('restaurant-food', 'Restaurant & Food', 9),
('customer-service', 'Customer Service', 10),
('technology', 'Technology', 11),
('manufacturing', 'Manufacturing', 12),
('contracts-legal', 'Contracts & Legal', 13),
('property-construction', 'Property & Construction', 14),
('training-education', 'Training & Education', 15);
