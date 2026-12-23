-- Sample quotes matching lib/quotes.ts
-- Safe to re-run: existing rows with the same quote text + movie are skipped.

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'May the Force be with you.', 'Star Wars', 1977, 'Han Solo', 'Harrison Ford', '{"hopeful","wholesome"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'May the Force be with you.' and movie_title = 'Star Wars'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Here''s looking at you, kid.', 'Casablanca', 1942, 'Rick Blaine', 'Humphrey Bogart', '{"romantic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Here''s looking at you, kid.' and movie_title = 'Casablanca'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''ll be back.', 'The Terminator', 1984, 'The Terminator', 'Arnold Schwarzenegger', '{"threatening"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''ll be back.' and movie_title = 'The Terminator'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m the king of the world!', 'Titanic', 1997, 'Jack Dawson', 'Leonardo DiCaprio', '{"triumphant"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m the king of the world!' and movie_title = 'Titanic'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Life is like a box of chocolates.', 'Forrest Gump', 1994, 'Forrest Gump', 'Tom Hanks', '{"wholesome","inspirational"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Life is like a box of chocolates.' and movie_title = 'Forrest Gump'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'To infinity and beyond!', 'Toy Story', 1995, 'Buzz Lightyear', 'Tim Allen', '{"inspirational","wholesome"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'To infinity and beyond!' and movie_title = 'Toy Story'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Just keep swimming.', 'Finding Nemo', 2003, 'Dory', 'Ellen DeGeneres', '{"inspirational","wholesome"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Just keep swimming.' and movie_title = 'Finding Nemo'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Bond. James Bond.', 'Dr. No', 1962, 'James Bond', 'Sean Connery', '{"cool"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Bond. James Bond.' and movie_title = 'Dr. No'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Why so serious?', 'The Dark Knight', 2008, 'The Joker', 'Heath Ledger', '{"threatening","sarcastic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Why so serious?' and movie_title = 'The Dark Knight'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Show me the money!', 'Jerry Maguire', 1996, 'Rod Tidwell', 'Cuba Gooding Jr.', '{"comic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Show me the money!' and movie_title = 'Jerry Maguire'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Great Scott!', 'Back to the Future', 1985, 'Doc Brown', 'Christopher Lloyd', '{"comic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Great Scott!' and movie_title = 'Back to the Future'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I feel the need—the need for speed!', 'Top Gun', 1986, 'Pete Mitchell', 'Tom Cruise', '{"boastful"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I feel the need—the need for speed!' and movie_title = 'Top Gun'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You''re gonna need a bigger boat.', 'Jaws', 1975, 'Martin Brody', 'Roy Scheider', '{"understated"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You''re gonna need a bigger boat.' and movie_title = 'Jaws'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You can''t handle the truth!', 'A Few Good Men', 1992, 'Nathan Jessup', 'Jack Nicholson', '{"angry"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You can''t handle the truth!' and movie_title = 'A Few Good Men'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m going to make him an offer he can''t refuse.', 'The Godfather', 1972, 'Vito Corleone', 'Marlon Brando', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m going to make him an offer he can''t refuse.' and movie_title = 'The Godfather'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You shall not pass!', 'The Lord of the Rings: The Fellowship of the Ring', 2001, 'Gandalf', 'Ian McKellen', '{"defiant"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You shall not pass!' and movie_title = 'The Lord of the Rings: The Fellowship of the Ring'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'No, I am your father.', 'Star Wars: The Empire Strikes Back', 1980, 'Darth Vader', 'James Earl Jones', '{"shocking"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'No, I am your father.' and movie_title = 'Star Wars: The Empire Strikes Back'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Hasta la vista, baby.', 'Terminator 2: Judgment Day', 1991, 'The Terminator', 'Arnold Schwarzenegger', '{"cool","threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Hasta la vista, baby.' and movie_title = 'Terminator 2: Judgment Day'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Roads? Where we''re going, we don''t need roads.', 'Back to the Future', 1985, 'Doc Brown', 'Christopher Lloyd', '{"comic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Roads? Where we''re going, we don''t need roads.' and movie_title = 'Back to the Future'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Nobody puts Baby in a corner.', 'Dirty Dancing', 1987, 'Johnny Castle', 'Patrick Swayze', '{"romantic","defiant"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Nobody puts Baby in a corner.' and movie_title = 'Dirty Dancing'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I see dead people.', 'The Sixth Sense', 1999, 'Cole Sear', 'Haley Joel Osment', '{"eerie"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I see dead people.' and movie_title = 'The Sixth Sense'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Wax on, wax off.', 'The Karate Kid', 1984, 'Mr. Miyagi', 'Pat Morita', '{"wholesome"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Wax on, wax off.' and movie_title = 'The Karate Kid'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Carpe diem. Seize the day.', 'Dead Poets Society', 1989, 'John Keating', 'Robin Williams', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Carpe diem. Seize the day.' and movie_title = 'Dead Poets Society'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Keep the change, ya filthy animal.', 'Home Alone', 1990, 'Kevin McCallister', 'Macaulay Culkin', '{"comic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Keep the change, ya filthy animal.' and movie_title = 'Home Alone'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'As if!', 'Clueless', 1995, 'Cher Horowitz', 'Alicia Silverstone', '{"sarcastic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'As if!' and movie_title = 'Clueless'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Say hello to my little friend!', 'Scarface', 1983, 'Tony Montana', 'Al Pacino', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Say hello to my little friend!' and movie_title = 'Scarface'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'My precious.', 'The Lord of the Rings: The Two Towers', 2002, 'Gollum', 'Andy Serkis', '{"eerie"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'My precious.' and movie_title = 'The Lord of the Rings: The Two Towers'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Here''s Johnny!', 'The Shining', 1980, 'Jack Torrance', 'Jack Nicholson', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Here''s Johnny!' and movie_title = 'The Shining'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Toto, I''ve a feeling we''re not in Kansas anymore.', 'The Wizard of Oz', 1939, 'Dorothy Gale', 'Judy Garland', '{"wonder"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Toto, I''ve a feeling we''re not in Kansas anymore.' and movie_title = 'The Wizard of Oz'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I volunteer as tribute!', 'The Hunger Games', 2012, 'Katniss Everdeen', 'Jennifer Lawrence', '{"brave"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I volunteer as tribute!' and movie_title = 'The Hunger Games'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You talkin'' to me?', 'Taxi Driver', 1976, 'Travis Bickle', 'Robert De Niro', '{"threatening"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You talkin'' to me?' and movie_title = 'Taxi Driver'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Frankly, my dear, I don''t give a damn.', 'Gone with the Wind', 1939, 'Rhett Butler', 'Clark Gable', '{"cold"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Frankly, my dear, I don''t give a damn.' and movie_title = 'Gone with the Wind'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Go ahead, make my day.', 'Sudden Impact', 1983, 'Harry Callahan', 'Clint Eastwood', '{"threatening"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Go ahead, make my day.' and movie_title = 'Sudden Impact'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m walkin'' here!', 'Midnight Cowboy', 1969, 'Ratso Rizzo', 'Dustin Hoffman', '{"angry"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m walkin'' here!' and movie_title = 'Midnight Cowboy'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Houston, we''ve had a problem.', 'Apollo 13', 1995, 'Jim Lovell', 'Tom Hanks', '{"understated"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Houston, we''ve had a problem.' and movie_title = 'Apollo 13'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Keep your friends close, but your enemies closer.', 'The Godfather Part II', 1974, 'Michael Corleone', 'Al Pacino', '{"cold"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Keep your friends close, but your enemies closer.' and movie_title = 'The Godfather Part II'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''ll have what she''s having.', 'When Harry Met Sally...', 1989, 'Customer', 'Estelle Reiner', '{"comic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''ll have what she''s having.' and movie_title = 'When Harry Met Sally...'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Play it, Sam.', 'Casablanca', 1942, 'Ilsa Lund', 'Ingrid Bergman', '{"romantic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Play it, Sam.' and movie_title = 'Casablanca'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Round up the usual suspects.', 'Casablanca', 1942, 'Louis Renault', 'Claude Rains', '{"dry"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Round up the usual suspects.' and movie_title = 'Casablanca'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'After all this time? Always.', 'Harry Potter and the Deathly Hallows – Part 2', 2011, 'Severus Snape', 'Alan Rickman', '{"romantic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'After all this time? Always.' and movie_title = 'Harry Potter and the Deathly Hallows – Part 2'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Get busy living, or get busy dying.', 'The Shawshank Redemption', 1994, 'Andy Dufresne', 'Tim Robbins', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Get busy living, or get busy dying.' and movie_title = 'The Shawshank Redemption'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'E.T. phone home.', 'E.T. the Extra-Terrestrial', 1982, 'E.T.', 'Pat Welsh', '{"wholesome"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'E.T. phone home.' and movie_title = 'E.T. the Extra-Terrestrial'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Love means never having to say you''re sorry.', 'Love Story', 1970, 'Jennifer Cavilleri', 'Ali MacGraw', '{"romantic"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Love means never having to say you''re sorry.' and movie_title = 'Love Story'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Leave the gun. Take the cannoli.', 'The Godfather', 1972, 'Peter Clemenza', 'Richard Castellano', '{"dry"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Leave the gun. Take the cannoli.' and movie_title = 'The Godfather'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'This is the beginning of a beautiful friendship.', 'Casablanca', 1942, 'Rick Blaine', 'Humphrey Bogart', '{"wholesome"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'This is the beginning of a beautiful friendship.' and movie_title = 'Casablanca'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Hope is a good thing, maybe the best of things.', 'The Shawshank Redemption', 1994, 'Andy Dufresne', 'Tim Robbins', '{"inspirational"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Hope is a good thing, maybe the best of things.' and movie_title = 'The Shawshank Redemption'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'There''s no place like home.', 'The Wizard of Oz', 1939, 'Dorothy Gale', 'Judy Garland', '{"wholesome"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'There''s no place like home.' and movie_title = 'The Wizard of Oz'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Fasten your seatbelts. It''s going to be a bumpy night.', 'All About Eve', 1950, 'Margo Channing', 'Bette Davis', '{"witty"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Fasten your seatbelts. It''s going to be a bumpy night.' and movie_title = 'All About Eve'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Well, nobody''s perfect.', 'Some Like It Hot', 1959, 'Osgood Fielding III', 'Joe E. Brown', '{"comic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Well, nobody''s perfect.' and movie_title = 'Some Like It Hot'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m as mad as hell, and I''m not going to take this anymore!', 'Network', 1976, 'Howard Beale', 'Peter Finch', '{"angry"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m as mad as hell, and I''m not going to take this anymore!' and movie_title = 'Network'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Rosebud.', 'Citizen Kane', 1941, 'Charles Foster Kane', 'Orson Welles', '{"mysterious"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Rosebud.' and movie_title = 'Citizen Kane'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Stella!', 'A Streetcar Named Desire', 1951, 'Stanley Kowalski', 'Marlon Brando', '{"desperate"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Stella!' and movie_title = 'A Streetcar Named Desire'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'What we''ve got here is failure to communicate.', 'Cool Hand Luke', 1967, 'Captain', 'Strother Martin', '{"cold"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'What we''ve got here is failure to communicate.' and movie_title = 'Cool Hand Luke'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'There is no spoon.', 'The Matrix', 1999, 'Spoon Boy', 'Rowan Witt', '{"mysterious"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'There is no spoon.' and movie_title = 'The Matrix'
);
