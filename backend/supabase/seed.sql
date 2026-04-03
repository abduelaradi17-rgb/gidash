insert into cities (id, name_ar) values
('tripoli', 'طرابلس'),
('benghazi', 'بنغازي')
on conflict do nothing;

insert into categories (id, name_ar) values
('cat_elec', 'إلكترونيات'),
('cat_furn', 'أثاث'),
('cat_sport', 'رياضة')
on conflict do nothing;
