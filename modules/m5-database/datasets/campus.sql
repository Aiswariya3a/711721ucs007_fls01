CREATE TABLE events (id INTEGER PRIMARY KEY, title TEXT, date TEXT, place TEXT, seats INTEGER);
INSERT INTO events VALUES
  (1, 'Python Buildathon', '2027-01-08', 'Lab 3', 40),
  (2, 'Web Design Workshop', '2027-01-15', 'Seminar Hall', 25),
  (3, 'Git and GitHub FDP', '2027-01-22', 'Lab 1', 30),
  (4, 'Robotics Club Demo', '2027-01-29', 'Workshop Bay', 2),
  (5, 'Flask Workshop', '2027-02-05', 'Lab 3', 30),
  (6, 'AI Ideas Hackathon', '2027-02-12', 'Main Auditorium', 120);
CREATE TABLE registrations (id INTEGER PRIMARY KEY, event_id INTEGER REFERENCES events (id), name TEXT, email TEXT);
INSERT INTO registrations VALUES
  (1, 1, 'Asha', 'asha@college.edu'),
  (2, 1, 'Ravi', 'ravi@college.edu'),
  (3, 1, 'Meena', 'meena@college.edu'),
  (4, 2, 'Asha', 'asha@college.edu'),
  (5, 3, 'Karthik', 'karthik@college.edu'),
  (6, 4, 'Divya', 'divya@college.edu'),
  (7, 4, 'Arun', 'arun@college.edu'),
  (8, 6, 'Ravi', 'ravi@college.edu'),
  (9, 6, 'Meena', 'meena@college.edu'),
  (10, 6, 'Sana', 'sana@college.edu');
