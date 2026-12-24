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

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Hakuna Matata.', 'The Lion King', 1994, 'Timon', 'Nathan Lane', '{"funny","wholesome"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Hakuna Matata.' and movie_title = 'The Lion King'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I am Iron Man.', 'Iron Man', 2008, 'Tony Stark', 'Robert Downey Jr.', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I am Iron Man.' and movie_title = 'Iron Man'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I am Groot.', 'Guardians of the Galaxy', 2014, 'Groot', 'Vin Diesel', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I am Groot.' and movie_title = 'Guardians of the Galaxy'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You''re a wizard, Harry.', 'Harry Potter and the Sorcerer''s Stone', 2001, 'Rubeus Hagrid', 'Robbie Coltrane', '{"wonder"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You''re a wizard, Harry.' and movie_title = 'Harry Potter and the Sorcerer''s Stone'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You complete me.', 'Jerry Maguire', 1996, 'Jerry Maguire', 'Tom Cruise', '{"romantic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You complete me.' and movie_title = 'Jerry Maguire'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You can''t sit with us!', 'Mean Girls', 2004, 'Regina George', 'Rachel McAdams', '{"sarcastic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You can''t sit with us!' and movie_title = 'Mean Girls'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'That is so fetch!', 'Mean Girls', 2004, 'Gretchen Wieners', 'Lacey Chabert', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'That is so fetch!' and movie_title = 'Mean Girls'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Inconceivable!', 'The Princess Bride', 1987, 'Vizzini', 'Wallace Shawn', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Inconceivable!' and movie_title = 'The Princess Bride'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'This is Sparta!', '300', 2006, 'King Leonidas', 'Gerard Butler', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'This is Sparta!' and movie_title = '300'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Avengers... assemble.', 'Avengers: Endgame', 2019, 'Steve Rogers', 'Chris Evans', '{"dramatic","inspirational"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Avengers... assemble.' and movie_title = 'Avengers: Endgame'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Remember who you are.', 'The Lion King', 1994, 'Mufasa', 'James Earl Jones', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Remember who you are.' and movie_title = 'The Lion King'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You had me at hello.', 'Jerry Maguire', 1996, 'Dorothy Boyd', 'Renée Zellweger', '{"romantic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You had me at hello.' and movie_title = 'Jerry Maguire'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'With great power comes great responsibility.', 'Spider-Man', 2002, 'Uncle Ben', 'Cliff Robertson', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'With great power comes great responsibility.' and movie_title = 'Spider-Man'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Do. Or do not. There is no try.', 'Star Wars: The Empire Strikes Back', 1980, 'Yoda', 'Frank Oz', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Do. Or do not. There is no try.' and movie_title = 'Star Wars: The Empire Strikes Back'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'These aren''t the droids you''re looking for.', 'Star Wars', 1977, 'Obi-Wan Kenobi', 'Alec Guinness', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'These aren''t the droids you''re looking for.' and movie_title = 'Star Wars'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The Dude abides.', 'The Big Lebowski', 1998, 'The Dude', 'Jeff Bridges', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The Dude abides.' and movie_title = 'The Big Lebowski'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Life finds a way.', 'Jurassic Park', 1993, 'Ian Malcolm', 'Jeff Goldblum', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Life finds a way.' and movie_title = 'Jurassic Park'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I see you.', 'Avatar', 2009, 'Neytiri', 'Zoe Saldaña', '{"romantic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I see you.' and movie_title = 'Avatar'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'As you wish.', 'The Princess Bride', 1987, 'Westley', 'Cary Elwes', '{"romantic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'As you wish.' and movie_title = 'The Princess Bride'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Surely you can''t be serious.', 'Airplane!', 1980, 'Ted Striker', 'Robert Hays', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Surely you can''t be serious.' and movie_title = 'Airplane!'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I am serious. And don''t call me Shirley.', 'Airplane!', 1980, 'Dr. Rumack', 'Leslie Nielsen', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I am serious. And don''t call me Shirley.' and movie_title = 'Airplane!'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'May the odds be ever in your favor.', 'The Hunger Games', 2012, 'Effie Trinket', 'Elizabeth Banks', '{"sarcastic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'May the odds be ever in your favor.' and movie_title = 'The Hunger Games'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Never tell me the odds.', 'Star Wars: The Empire Strikes Back', 1980, 'Han Solo', 'Harrison Ford', '{"sarcastic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Never tell me the odds.' and movie_title = 'Star Wars: The Empire Strikes Back'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I find your lack of faith disturbing.', 'Star Wars', 1977, 'Darth Vader', 'James Earl Jones', '{"threatening"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I find your lack of faith disturbing.' and movie_title = 'Star Wars'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Yeah, well, that''s just, like, your opinion, man.', 'The Big Lebowski', 1998, 'The Dude', 'Jeff Bridges', '{"sarcastic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Yeah, well, that''s just, like, your opinion, man.' and movie_title = 'The Big Lebowski'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Clever girl.', 'Jurassic Park', 1993, 'Robert Muldoon', 'Bob Peck', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Clever girl.' and movie_title = 'Jurassic Park'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'We''ll always have Paris.', 'Casablanca', 1942, 'Rick Blaine', 'Humphrey Bogart', '{"romantic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'We''ll always have Paris.' and movie_title = 'Casablanca'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Greed, for lack of a better word, is good.', 'Wall Street', 1987, 'Gordon Gekko', 'Michael Douglas', '{"sarcastic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Greed, for lack of a better word, is good.' and movie_title = 'Wall Street'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Open the pod bay doors, HAL.', '2001: A Space Odyssey', 1968, 'Dave Bowman', 'Keir Dullea', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Open the pod bay doors, HAL.' and movie_title = '2001: A Space Odyssey'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m sorry, Dave. I''m afraid I can''t do that.', '2001: A Space Odyssey', 1968, 'HAL 9000', 'Douglas Rain', '{"cold"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m sorry, Dave. I''m afraid I can''t do that.' and movie_title = '2001: A Space Odyssey'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I coulda been a contender.', 'On the Waterfront', 1954, 'Terry Malloy', 'Marlon Brando', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I coulda been a contender.' and movie_title = 'On the Waterfront'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Are you not entertained?', 'Gladiator', 2000, 'Maximus', 'Russell Crowe', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Are you not entertained?' and movie_title = 'Gladiator'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The first rule of Fight Club is: You do not talk about Fight Club.', 'Fight Club', 1999, 'Tyler Durden', 'Brad Pitt', '{"defiant"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The first rule of Fight Club is: You do not talk about Fight Club.' and movie_title = 'Fight Club'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I got a bad feeling about this.', 'Star Wars', 1977, 'Han Solo', 'Harrison Ford', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I got a bad feeling about this.' and movie_title = 'Star Wars'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Of all the gin joints in all the towns in all the world, she walks into mine.', 'Casablanca', 1942, 'Rick Blaine', 'Humphrey Bogart', '{"romantic","dramatic"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Of all the gin joints in all the towns in all the world, she walks into mine.' and movie_title = 'Casablanca'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I love the smell of napalm in the morning.', 'Apocalypse Now', 1979, 'Bill Kilgore', 'Robert Duvall', '{"dark"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I love the smell of napalm in the morning.' and movie_title = 'Apocalypse Now'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'What we do in life echoes in eternity.', 'Gladiator', 2000, 'Maximus', 'Russell Crowe', '{"inspirational"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'What we do in life echoes in eternity.' and movie_title = 'Gladiator'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Just when I thought I was out, they pull me back in.', 'The Godfather Part III', 1990, 'Michael Corleone', 'Al Pacino', '{"dramatic"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Just when I thought I was out, they pull me back in.' and movie_title = 'The Godfather Part III'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I wish I knew how to quit you.', 'Brokeback Mountain', 2005, 'Jack Twist', 'Jake Gyllenhaal', '{"dramatic"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I wish I knew how to quit you.' and movie_title = 'Brokeback Mountain'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Pay no attention to that man behind the curtain!', 'The Wizard of Oz', 1939, 'The Wizard', 'Frank Morgan', '{"dramatic"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Pay no attention to that man behind the curtain!' and movie_title = 'The Wizard of Oz'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'All right, Mr. DeMille, I''m ready for my close-up.', 'Sunset Boulevard', 1950, 'Norma Desmond', 'Gloria Swanson', '{"dramatic"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'All right, Mr. DeMille, I''m ready for my close-up.' and movie_title = 'Sunset Boulevard'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The horror. The horror.', 'Apocalypse Now', 1979, 'Colonel Kurtz', 'Marlon Brando', '{"dark"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The horror. The horror.' and movie_title = 'Apocalypse Now'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Shane. Come back!', 'Shane', 1953, 'Joey Starrett', 'Brandon De Wilde', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Shane. Come back!' and movie_title = 'Shane'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Badges? We ain''t got no badges!', 'The Treasure of the Sierra Madre', 1948, 'Gold Hat', 'Alfonso Bedoya', '{"funny","threatening"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Badges? We ain''t got no badges!' and movie_title = 'The Treasure of the Sierra Madre'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Hello, gorgeous.', 'Funny Girl', 1968, 'Fanny Brice', 'Barbra Streisand', '{"funny"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Hello, gorgeous.' and movie_title = 'Funny Girl'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'My name is Inigo Montoya.', 'The Princess Bride', 1987, 'Inigo Montoya', 'Mandy Patinkin', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'My name is Inigo Montoya.' and movie_title = 'The Princess Bride'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Attica! Attica!', 'Dog Day Afternoon', 1975, 'Sonny Wortzik', 'Al Pacino', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Attica! Attica!' and movie_title = 'Dog Day Afternoon'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You is kind. You is smart. You is important.', 'The Help', 2011, 'Aibileen Clark', 'Viola Davis', '{"inspirational"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You is kind. You is smart. You is important.' and movie_title = 'The Help'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Get in, loser. We''re going shopping.', 'Mean Girls', 2004, 'Regina George', 'Rachel McAdams', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Get in, loser. We''re going shopping.' and movie_title = 'Mean Girls'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'On Wednesdays we wear pink.', 'Mean Girls', 2004, 'Karen Smith', 'Amanda Seyfried', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'On Wednesdays we wear pink.' and movie_title = 'Mean Girls'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'That''s my secret, Captain. I''m always angry.', 'The Avengers', 2012, 'Bruce Banner', 'Mark Ruffalo', '{"witty","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'That''s my secret, Captain. I''m always angry.' and movie_title = 'The Avengers'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Wakanda forever!', 'Black Panther', 2018, 'T''Challa', 'Chadwick Boseman', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Wakanda forever!' and movie_title = 'Black Panther'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Ogres are like onions.', 'Shrek', 2001, 'Shrek', 'Mike Myers', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Ogres are like onions.' and movie_title = 'Shrek'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'No capes!', 'The Incredibles', 2004, 'Edna Mode', 'Brad Bird', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'No capes!' and movie_title = 'The Incredibles'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Anyone can cook.', 'Ratatouille', 2007, 'Auguste Gusteau', 'Brad Garrett', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Anyone can cook.' and movie_title = 'Ratatouille'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Do you trust me?', 'Aladdin', 1992, 'Aladdin', 'Scott Weinger', '{"romantic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Do you trust me?' and movie_title = 'Aladdin'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Snakes. Why''d it have to be snakes?', 'Raiders of the Lost Ark', 1981, 'Indiana Jones', 'Harrison Ford', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Snakes. Why''d it have to be snakes?' and movie_title = 'Raiders of the Lost Ark'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s not the years, honey. It''s the mileage.', 'Raiders of the Lost Ark', 1981, 'Indiana Jones', 'Harrison Ford', '{"witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s not the years, honey. It''s the mileage.' and movie_title = 'Raiders of the Lost Ark'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Welcome to the party, pal!', 'Die Hard', 1988, 'John McClane', 'Bruce Willis', '{"sarcastic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Welcome to the party, pal!' and movie_title = 'Die Hard'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I know kung fu.', 'The Matrix', 1999, 'Neo', 'Keanu Reeves', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I know kung fu.' and movie_title = 'The Matrix'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Game over, man! Game over!', 'Aliens', 1986, 'Hudson', 'Bill Paxton', '{"funny","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Game over, man! Game over!' and movie_title = 'Aliens'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Get to the chopper!', 'Predator', 1987, 'Dutch', 'Arnold Schwarzenegger', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Get to the chopper!' and movie_title = 'Predator'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Yo, Adrian!', 'Rocky', 1976, 'Rocky Balboa', 'Sylvester Stallone', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Yo, Adrian!' and movie_title = 'Rocky'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Funny how?', 'Goodfellas', 1990, 'Tommy DeVito', 'Joe Pesci', '{"tense"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Funny how?' and movie_title = 'Goodfellas'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'As far back as I can remember, I always wanted to be a gangster.', 'Goodfellas', 1990, 'Henry Hill', 'Ray Liotta', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'As far back as I can remember, I always wanted to be a gangster.' and movie_title = 'Goodfellas'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Stupid is as stupid does.', 'Forrest Gump', 1994, 'Forrest Gump', 'Tom Hanks', '{"funny","wholesome"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Stupid is as stupid does.' and movie_title = 'Forrest Gump'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Freedom!', 'Braveheart', 1995, 'William Wallace', 'Mel Gibson', '{"dramatic","inspirational"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Freedom!' and movie_title = 'Braveheart'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'One does not simply walk into Mordor.', 'The Lord of the Rings: The Fellowship of the Ring', 2001, 'Boromir', 'Sean Bean', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'One does not simply walk into Mordor.' and movie_title = 'The Lord of the Rings: The Fellowship of the Ring'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Some men just want to watch the world burn.', 'The Dark Knight', 2008, 'Alfred Pennyworth', 'Michael Caine', '{"dark"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Some men just want to watch the world burn.' and movie_title = 'The Dark Knight'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m flying, Jack!', 'Titanic', 1997, 'Rose DeWitt Bukater', 'Kate Winslet', '{"romantic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m flying, Jack!' and movie_title = 'Titanic'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Draw me like one of your French girls.', 'Titanic', 1997, 'Rose DeWitt Bukater', 'Kate Winslet', '{"romantic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Draw me like one of your French girls.' and movie_title = 'Titanic'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m also just a girl, standing in front of a boy, asking him to love her.', 'Notting Hill', 1999, 'Anna Scott', 'Julia Roberts', '{"romantic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m also just a girl, standing in front of a boy, asking him to love her.' and movie_title = 'Notting Hill'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Big mistake. Big. Huge!', 'Pretty Woman', 1990, 'Vivian Ward', 'Julia Roberts', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Big mistake. Big. Huge!' and movie_title = 'Pretty Woman'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'What, like it''s hard?', 'Legally Blonde', 2001, 'Elle Woods', 'Reese Witherspoon', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'What, like it''s hard?' and movie_title = 'Legally Blonde'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'That''s all.', 'The Devil Wears Prada', 2006, 'Miranda Priestly', 'Meryl Streep', '{"cold"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'That''s all.' and movie_title = 'The Devil Wears Prada'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Stay classy, San Diego.', 'Anchorman: The Legend of Ron Burgundy', 2004, 'Ron Burgundy', 'Will Ferrell', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Stay classy, San Diego.' and movie_title = 'Anchorman: The Legend of Ron Burgundy'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The best way to spread Christmas cheer is singing loud for all to hear.', 'Elf', 2003, 'Buddy', 'Will Ferrell', '{"funny","wholesome"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The best way to spread Christmas cheer is singing loud for all to hear.' and movie_title = 'Elf'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You killed my father. Prepare to die.', 'The Princess Bride', 1987, 'Inigo Montoya', 'Mandy Patinkin', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You killed my father. Prepare to die.' and movie_title = 'The Princess Bride'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Life moves pretty fast. If you don''t stop and look around once in a while, you could miss it.', 'Ferris Bueller''s Day Off', 1986, 'Ferris Bueller', 'Matthew Broderick', '{"witty"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Life moves pretty fast. If you don''t stop and look around once in a while, you could miss it.' and movie_title = 'Ferris Bueller''s Day Off'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Bueller? Bueller?', 'Ferris Bueller''s Day Off', 1986, 'Economics Teacher', 'Ben Stein', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Bueller? Bueller?' and movie_title = 'Ferris Bueller''s Day Off'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Ditto.', 'Ghost', 1990, 'Sam Wheat', 'Patrick Swayze', '{"romantic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Ditto.' and movie_title = 'Ghost'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m an excellent driver.', 'Rain Man', 1988, 'Raymond Babbitt', 'Dustin Hoffman', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m an excellent driver.' and movie_title = 'Rain Man'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'How do you like them apples?', 'Good Will Hunting', 1997, 'Will Hunting', 'Matt Damon', '{"sarcastic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'How do you like them apples?' and movie_title = 'Good Will Hunting'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s not your fault.', 'Good Will Hunting', 1997, 'Sean Maguire', 'Robin Williams', '{"emotional"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s not your fault.' and movie_title = 'Good Will Hunting'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Don''t ever let somebody tell you you can''t do something.', 'The Pursuit of Happyness', 2006, 'Chris Gardner', 'Will Smith', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Don''t ever let somebody tell you you can''t do something.' and movie_title = 'The Pursuit of Happyness'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select '1.21 gigawatts!', 'Back to the Future', 1985, 'Doc Brown', 'Christopher Lloyd', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = '1.21 gigawatts!' and movie_title = 'Back to the Future'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I can do this all day.', 'Captain America: The First Avenger', 2011, 'Steve Rogers', 'Chris Evans', '{"defiant"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I can do this all day.' and movie_title = 'Captain America: The First Avenger'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'And why do we fall, Bruce? So we can learn to pick ourselves up.', 'Batman Begins', 2005, 'Thomas Wayne', 'Linus Roache', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'And why do we fall, Bruce? So we can learn to pick ourselves up.' and movie_title = 'Batman Begins'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'A martini. Shaken, not stirred.', 'Goldfinger', 1964, 'James Bond', 'Sean Connery', '{"cool"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'A martini. Shaken, not stirred.' and movie_title = 'Goldfinger'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Don''t cross the streams.', 'Ghostbusters', 1984, 'Egon Spengler', 'Harold Ramis', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Don''t cross the streams.' and movie_title = 'Ghostbusters'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Adventure is out there!', 'Up', 2009, 'Charles Muntz', 'Christopher Plummer', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Adventure is out there!' and movie_title = 'Up'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Some people are worth melting for.', 'Frozen', 2013, 'Olaf', 'Josh Gad', '{"wholesome"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Some people are worth melting for.' and movie_title = 'Frozen'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The internet''s not written in pencil, Mark. It''s written in ink.', 'The Social Network', 2010, 'Erica Albright', 'Rooney Mara', '{"sharp"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The internet''s not written in pencil, Mark. It''s written in ink.' and movie_title = 'The Social Network'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You know what the difference is between you and me? I make this look good.', 'Men in Black', 1997, 'Agent J', 'Will Smith', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You know what the difference is between you and me? I make this look good.' and movie_title = 'Men in Black'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Never give up. Never surrender!', 'Galaxy Quest', 1999, 'Jason Nesmith', 'Tim Allen', '{"funny","inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Never give up. Never surrender!' and movie_title = 'Galaxy Quest'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Good morning, and in case I don''t see ya, good afternoon, good evening, and good night!', 'The Truman Show', 1998, 'Truman Burbank', 'Jim Carrey', '{"funny","wholesome"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Good morning, and in case I don''t see ya, good afternoon, good evening, and good night!' and movie_title = 'The Truman Show'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Today we celebrate our Independence Day!', 'Independence Day', 1996, 'President Whitmore', 'Bill Pullman', '{"inspirational","dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Today we celebrate our Independence Day!' and movie_title = 'Independence Day'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Not quite my tempo.', 'Whiplash', 2014, 'Terence Fletcher', 'J.K. Simmons', '{"tense"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Not quite my tempo.' and movie_title = 'Whiplash'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'What''s the most you ever lost on a coin toss?', 'No Country for Old Men', 2007, 'Anton Chigurh', 'Javier Bardem', '{"tense"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'What''s the most you ever lost on a coin toss?' and movie_title = 'No Country for Old Men'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I drink your milkshake!', 'There Will Be Blood', 2007, 'Daniel Plainview', 'Daniel Day-Lewis', '{"dramatic"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I drink your milkshake!' and movie_title = 'There Will Be Blood'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Witness me.', 'Mad Max: Fury Road', 2015, 'Nux', 'Nicholas Hoult', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Witness me.' and movie_title = 'Mad Max: Fury Road'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Oh, what a day... what a lovely day!', 'Mad Max: Fury Road', 2015, 'Nux', 'Nicholas Hoult', '{"funny","dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Oh, what a day... what a lovely day!' and movie_title = 'Mad Max: Fury Road'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Welcome to Earth!', 'Independence Day', 1996, 'Captain Steven Hiller', 'Will Smith', '{"witty"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Welcome to Earth!' and movie_title = 'Independence Day'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'After all, tomorrow is another day.', 'Gone with the Wind', 1939, 'Scarlett O''Hara', 'Vivien Leigh', '{"hopeful","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'After all, tomorrow is another day.' and movie_title = 'Gone with the Wind'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''ll get you, my pretty, and your little dog too!', 'The Wizard of Oz', 1939, 'Wicked Witch of the West', 'Margaret Hamilton', '{"threatening"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''ll get you, my pretty, and your little dog too!' and movie_title = 'The Wizard of Oz'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m melting! Melting!', 'The Wizard of Oz', 1939, 'Wicked Witch of the West', 'Margaret Hamilton', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m melting! Melting!' and movie_title = 'The Wizard of Oz'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The stuff that dreams are made of.', 'The Maltese Falcon', 1941, 'Sam Spade', 'Humphrey Bogart', '{"dry"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The stuff that dreams are made of.' and movie_title = 'The Maltese Falcon'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I stick my neck out for nobody.', 'Casablanca', 1942, 'Rick Blaine', 'Humphrey Bogart', '{"cold"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I stick my neck out for nobody.' and movie_title = 'Casablanca'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Mother of mercy, is this the end of Rico?', 'Little Caesar', 1931, 'Rico Bandello', 'Edward G. Robinson', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Mother of mercy, is this the end of Rico?' and movie_title = 'Little Caesar'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Made it, Ma! Top of the world!', 'White Heat', 1949, 'Cody Jarrett', 'James Cagney', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Made it, Ma! Top of the world!' and movie_title = 'White Heat'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You know how to whistle, don''t you?', 'To Have and Have Not', 1944, 'Marie Browning', 'Lauren Bacall', '{"romantic","witty"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You know how to whistle, don''t you?' and movie_title = 'To Have and Have Not'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'A boy''s best friend is his mother.', 'Psycho', 1960, 'Norman Bates', 'Anthony Perkins', '{"eerie"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'A boy''s best friend is his mother.' and movie_title = 'Psycho'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'We all go a little mad sometimes.', 'Psycho', 1960, 'Norman Bates', 'Anthony Perkins', '{"eerie"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'We all go a little mad sometimes.' and movie_title = 'Psycho'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Get your stinking paws off me, you damned dirty ape!', 'Planet of the Apes', 1968, 'George Taylor', 'Charlton Heston', '{"angry"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Get your stinking paws off me, you damned dirty ape!' and movie_title = 'Planet of the Apes'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You maniacs! You blew it up!', 'Planet of the Apes', 1968, 'George Taylor', 'Charlton Heston', '{"angry","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You maniacs! You blew it up!' and movie_title = 'Planet of the Apes'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Forget it, Jake. It''s Chinatown.', 'Chinatown', 1974, 'Lawrence Walsh', 'Joe Mantell', '{"cold","dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Forget it, Jake. It''s Chinatown.' and movie_title = 'Chinatown'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Gentlemen, you can''t fight in here! This is the War Room!', 'Dr. Strangelove', 1964, 'President Merkin Muffley', 'Peter Sellers', '{"funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Gentlemen, you can''t fight in here! This is the War Room!' and movie_title = 'Dr. Strangelove'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The trick, William Potter, is not minding that it hurts.', 'Lawrence of Arabia', 1962, 'T.E. Lawrence', 'Peter O''Toole', '{"witty"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The trick, William Potter, is not minding that it hurts.' and movie_title = 'Lawrence of Arabia'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Who are those guys?', 'Butch Cassidy and the Sundance Kid', 1969, 'Butch Cassidy', 'Paul Newman', '{"funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Who are those guys?' and movie_title = 'Butch Cassidy and the Sundance Kid'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You''ve got to ask yourself one question: Do I feel lucky? Well, do ya, punk?', 'Dirty Harry', 1971, 'Harry Callahan', 'Clint Eastwood', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You''ve got to ask yourself one question: Do I feel lucky? Well, do ya, punk?' and movie_title = 'Dirty Harry'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Someday a real rain will come and wash all this scum off the streets.', 'Taxi Driver', 1976, 'Travis Bickle', 'Robert De Niro', '{"dark"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Someday a real rain will come and wash all this scum off the streets.' and movie_title = 'Taxi Driver'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Help me, Obi-Wan Kenobi. You''re my only hope.', 'Star Wars', 1977, 'Princess Leia', 'Carrie Fisher', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Help me, Obi-Wan Kenobi. You''re my only hope.' and movie_title = 'Star Wars'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'That''s no moon. It''s a space station.', 'Star Wars', 1977, 'Obi-Wan Kenobi', 'Alec Guinness', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'That''s no moon. It''s a space station.' and movie_title = 'Star Wars'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I love you.', 'Star Wars: The Empire Strikes Back', 1980, 'Princess Leia', 'Carrie Fisher', '{"romantic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I love you.' and movie_title = 'Star Wars: The Empire Strikes Back'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I know.', 'Star Wars: The Empire Strikes Back', 1980, 'Han Solo', 'Harrison Ford', '{"romantic","cool"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I know.' and movie_title = 'Star Wars: The Empire Strikes Back'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s a trap!', 'Star Wars: Return of the Jedi', 1983, 'Admiral Ackbar', 'Erik Bauersfeld', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s a trap!' and movie_title = 'Star Wars: Return of the Jedi'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Come with me if you want to live.', 'The Terminator', 1984, 'Kyle Reese', 'Michael Biehn', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Come with me if you want to live.' and movie_title = 'The Terminator'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'All those moments will be lost in time, like tears in rain.', 'Blade Runner', 1982, 'Roy Batty', 'Rutger Hauer', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'All those moments will be lost in time, like tears in rain.' and movie_title = 'Blade Runner'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''ve seen things you people wouldn''t believe.', 'Blade Runner', 1982, 'Roy Batty', 'Rutger Hauer', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''ve seen things you people wouldn''t believe.' and movie_title = 'Blade Runner'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I say we take off and nuke the entire site from orbit. It''s the only way to be sure.', 'Aliens', 1986, 'Ellen Ripley', 'Sigourney Weaver', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I say we take off and nuke the entire site from orbit. It''s the only way to be sure.' and movie_title = 'Aliens'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Get away from her, you bitch!', 'Aliens', 1986, 'Ellen Ripley', 'Sigourney Weaver', '{"angry","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Get away from her, you bitch!' and movie_title = 'Aliens'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Now I have a machine gun. Ho ho ho.', 'Die Hard', 1988, 'Hans Gruber', 'Alan Rickman', '{"threatening","witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Now I have a machine gun. Ho ho ho.' and movie_title = 'Die Hard'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'He chose poorly.', 'Indiana Jones and the Last Crusade', 1989, 'Grail Knight', 'Robert Eddison', '{"dry"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'He chose poorly.' and movie_title = 'Indiana Jones and the Last Crusade'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Have fun storming the castle!', 'The Princess Bride', 1987, 'Miracle Max', 'Billy Crystal', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Have fun storming the castle!' and movie_title = 'The Princess Bride'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'O Captain! My Captain!', 'Dead Poets Society', 1989, 'Todd Anderson', 'Ethan Hawke', '{"inspirational","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'O Captain! My Captain!' and movie_title = 'Dead Poets Society'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Run, Forrest, run!', 'Forrest Gump', 1994, 'Jenny Curran', 'Hanna Hall', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Run, Forrest, run!' and movie_title = 'Forrest Gump'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Royale with cheese.', 'Pulp Fiction', 1994, 'Vincent Vega', 'John Travolta', '{"funny","cool"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Royale with cheese.' and movie_title = 'Pulp Fiction'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Zed''s dead, baby. Zed''s dead.', 'Pulp Fiction', 1994, 'Butch Coolidge', 'Bruce Willis', '{"dark"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Zed''s dead, baby. Zed''s dead.' and movie_title = 'Pulp Fiction'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Hello, Clarice.', 'The Silence of the Lambs', 1991, 'Hannibal Lecter', 'Anthony Hopkins', '{"eerie"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Hello, Clarice.' and movie_title = 'The Silence of the Lambs'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'A census taker once tried to test me. I ate his liver with some fava beans and a nice Chianti.', 'The Silence of the Lambs', 1991, 'Hannibal Lecter', 'Anthony Hopkins', '{"threatening","dark"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'A census taker once tried to test me. I ate his liver with some fava beans and a nice Chianti.' and movie_title = 'The Silence of the Lambs'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Hold onto your butts.', 'Jurassic Park', 1993, 'Ray Arnold', 'Samuel L. Jackson', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Hold onto your butts.' and movie_title = 'Jurassic Park'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Welcome to Jurassic Park.', 'Jurassic Park', 1993, 'John Hammond', 'Richard Attenborough', '{"wonder"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Welcome to Jurassic Park.' and movie_title = 'Jurassic Park'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'There''s a snake in my boot!', 'Toy Story', 1995, 'Woody', 'Tom Hanks', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'There''s a snake in my boot!' and movie_title = 'Toy Story'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You are a sad, strange little man.', 'Toy Story', 1995, 'Buzz Lightyear', 'Tim Allen', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You are a sad, strange little man.' and movie_title = 'Toy Story'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'At my signal, unleash hell.', 'Gladiator', 2000, 'Maximus', 'Russell Crowe', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'At my signal, unleash hell.' and movie_title = 'Gladiator'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Fly, you fools!', 'The Lord of the Rings: The Fellowship of the Ring', 2001, 'Gandalf', 'Ian McKellen', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Fly, you fools!' and movie_title = 'The Lord of the Rings: The Fellowship of the Ring'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'A wizard is never late, Frodo Baggins.', 'The Lord of the Rings: The Fellowship of the Ring', 2001, 'Gandalf', 'Ian McKellen', '{"witty"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'A wizard is never late, Frodo Baggins.' and movie_title = 'The Lord of the Rings: The Fellowship of the Ring'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I can''t carry it for you, but I can carry you.', 'The Lord of the Rings: The Return of the King', 2003, 'Samwise Gamgee', 'Sean Astin', '{"wholesome","dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I can''t carry it for you, but I can carry you.' and movie_title = 'The Lord of the Rings: The Return of the King'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You either die a hero, or you live long enough to see yourself become the villain.', 'The Dark Knight', 2008, 'Harvey Dent', 'Aaron Eckhart', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You either die a hero, or you live long enough to see yourself become the villain.' and movie_title = 'The Dark Knight'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You mustn''t be afraid to dream a little bigger, darling.', 'Inception', 2010, 'Eames', 'Tom Hardy', '{"witty"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You mustn''t be afraid to dream a little bigger, darling.' and movie_title = 'Inception'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'A million dollars isn''t cool. You know what''s cool? A billion dollars.', 'The Social Network', 2010, 'Sean Parker', 'Justin Timberlake', '{"sarcastic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'A million dollars isn''t cool. You know what''s cool? A billion dollars.' and movie_title = 'The Social Network'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I understood that reference.', 'The Avengers', 2012, 'Steve Rogers', 'Chris Evans', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I understood that reference.' and movie_title = 'The Avengers'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Puny god.', 'The Avengers', 2012, 'Hulk', 'Mark Ruffalo', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Puny god.' and movie_title = 'The Avengers'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I am inevitable.', 'Avengers: Endgame', 2019, 'Thanos', 'Josh Brolin', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I am inevitable.' and movie_title = 'Avengers: Endgame'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'And I am Iron Man.', 'Avengers: Endgame', 2019, 'Tony Stark', 'Robert Downey Jr.', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'And I am Iron Man.' and movie_title = 'Avengers: Endgame'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Perfectly balanced, as all things should be.', 'Avengers: Infinity War', 2018, 'Thanos', 'Josh Brolin', '{"cold"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Perfectly balanced, as all things should be.' and movie_title = 'Avengers: Infinity War'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'We are Groot.', 'Guardians of the Galaxy Vol. 2', 2017, 'Groot', 'Vin Diesel', '{"dramatic","wholesome"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'We are Groot.' and movie_title = 'Guardians of the Galaxy Vol. 2'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Dormammu, I''ve come to bargain.', 'Doctor Strange', 2016, 'Doctor Strange', 'Benedict Cumberbatch', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Dormammu, I''ve come to bargain.' and movie_title = 'Doctor Strange'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Genius, billionaire, playboy, philanthropist.', 'The Avengers', 2012, 'Tony Stark', 'Robert Downey Jr.', '{"witty"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Genius, billionaire, playboy, philanthropist.' and movie_title = 'The Avengers'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Happiness can be found even in the darkest of times, if one only remembers to turn on the light.', 'Harry Potter and the Prisoner of Azkaban', 2004, 'Albus Dumbledore', 'Michael Gambon', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Happiness can be found even in the darkest of times, if one only remembers to turn on the light.' and movie_title = 'Harry Potter and the Prisoner of Azkaban'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I solemnly swear that I am up to no good.', 'Harry Potter and the Prisoner of Azkaban', 2004, 'Fred Weasley', 'James Phelps', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I solemnly swear that I am up to no good.' and movie_title = 'Harry Potter and the Prisoner of Azkaban'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Why is the rum gone?', 'Pirates of the Caribbean: The Curse of the Black Pearl', 2003, 'Jack Sparrow', 'Johnny Depp', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Why is the rum gone?' and movie_title = 'Pirates of the Caribbean: The Curse of the Black Pearl'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'This is the day you will always remember as the day you almost caught Captain Jack Sparrow!', 'Pirates of the Caribbean: The Curse of the Black Pearl', 2003, 'Jack Sparrow', 'Johnny Depp', '{"funny","boastful"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'This is the day you will always remember as the day you almost caught Captain Jack Sparrow!' and movie_title = 'Pirates of the Caribbean: The Curse of the Black Pearl'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m kind of a big deal.', 'Anchorman: The Legend of Ron Burgundy', 2004, 'Ron Burgundy', 'Will Ferrell', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m kind of a big deal.' and movie_title = 'Anchorman: The Legend of Ron Burgundy'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Sixty percent of the time, it works every time.', 'Anchorman: The Legend of Ron Burgundy', 2004, 'Brian Fantana', 'Paul Rudd', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Sixty percent of the time, it works every time.' and movie_title = 'Anchorman: The Legend of Ron Burgundy'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'If you ain''t first, you''re last.', 'Talladega Nights: The Ballad of Ricky Bobby', 2006, 'Ricky Bobby', 'Will Ferrell', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'If you ain''t first, you''re last.' and movie_title = 'Talladega Nights: The Ballad of Ricky Bobby'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Shake and bake!', 'Talladega Nights: The Ballad of Ricky Bobby', 2006, 'Ricky Bobby', 'Will Ferrell', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Shake and bake!' and movie_title = 'Talladega Nights: The Ballad of Ricky Bobby'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Vote for Pedro.', 'Napoleon Dynamite', 2004, 'Napoleon Dynamite', 'Jon Heder', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Vote for Pedro.' and movie_title = 'Napoleon Dynamite'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Girls only want boyfriends who have great skills.', 'Napoleon Dynamite', 2004, 'Napoleon Dynamite', 'Jon Heder', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Girls only want boyfriends who have great skills.' and movie_title = 'Napoleon Dynamite'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'By all means, move at a glacial pace.', 'The Devil Wears Prada', 2006, 'Miranda Priestly', 'Meryl Streep', '{"sarcastic","cold"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'By all means, move at a glacial pace.' and movie_title = 'The Devil Wears Prada'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Florals? For spring? Groundbreaking.', 'The Devil Wears Prada', 2006, 'Miranda Priestly', 'Meryl Streep', '{"sarcastic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Florals? For spring? Groundbreaking.' and movie_title = 'The Devil Wears Prada'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'If you''re a bird, I''m a bird.', 'The Notebook', 2004, 'Noah Calhoun', 'Ryan Gosling', '{"romantic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'If you''re a bird, I''m a bird.' and movie_title = 'The Notebook'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You make me want to be a better man.', 'As Good as It Gets', 1997, 'Melvin Udall', 'Jack Nicholson', '{"romantic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You make me want to be a better man.' and movie_title = 'As Good as It Gets'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Now that''s what I call a close encounter.', 'Independence Day', 1996, 'Captain Steven Hiller', 'Will Smith', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Now that''s what I call a close encounter.' and movie_title = 'Independence Day'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Earn this.', 'Saving Private Ryan', 1998, 'Captain Miller', 'Tom Hanks', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Earn this.' and movie_title = 'Saving Private Ryan'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'They may take our lives, but they''ll never take our freedom!', 'Braveheart', 1995, 'William Wallace', 'Mel Gibson', '{"inspirational","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'They may take our lives, but they''ll never take our freedom!' and movie_title = 'Braveheart'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'What is your major malfunction?', 'Full Metal Jacket', 1987, 'Gunnery Sergeant Hartman', 'R. Lee Ermey', '{"angry"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'What is your major malfunction?' and movie_title = 'Full Metal Jacket'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Goooood morning, Vietnam!', 'Good Morning, Vietnam', 1987, 'Adrian Cronauer', 'Robin Williams', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Goooood morning, Vietnam!' and movie_title = 'Good Morning, Vietnam'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'That rug really tied the room together.', 'The Big Lebowski', 1998, 'The Dude', 'Jeff Bridges', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'That rug really tied the room together.' and movie_title = 'The Big Lebowski'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Careful, man, there''s a beverage here!', 'The Big Lebowski', 1998, 'The Dude', 'Jeff Bridges', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Careful, man, there''s a beverage here!' and movie_title = 'The Big Lebowski'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Deserve''s got nothing to do with it.', 'Unforgiven', 1992, 'Will Munny', 'Clint Eastwood', '{"cold","dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Deserve''s got nothing to do with it.' and movie_title = 'Unforgiven'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m your huckleberry.', 'Tombstone', 1993, 'Doc Holliday', 'Val Kilmer', '{"cool","threatening"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m your huckleberry.' and movie_title = 'Tombstone'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You have no power over me.', 'Labyrinth', 1986, 'Sarah Williams', 'Jennifer Connelly', '{"defiant"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You have no power over me.' and movie_title = 'Labyrinth'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Be excellent to each other.', 'Bill & Ted''s Excellent Adventure', 1989, 'Bill S. Preston', 'Alex Winter', '{"wholesome","funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Be excellent to each other.' and movie_title = 'Bill & Ted''s Excellent Adventure'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Party on, dudes!', 'Bill & Ted''s Excellent Adventure', 1989, 'Ted Theodore Logan', 'Keanu Reeves', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Party on, dudes!' and movie_title = 'Bill & Ted''s Excellent Adventure'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Strange things are afoot at the Circle K.', 'Bill & Ted''s Excellent Adventure', 1989, 'Ted Theodore Logan', 'Keanu Reeves', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Strange things are afoot at the Circle K.' and movie_title = 'Bill & Ted''s Excellent Adventure'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Yeah, baby!', 'Austin Powers: International Man of Mystery', 1997, 'Austin Powers', 'Mike Myers', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Yeah, baby!' and movie_title = 'Austin Powers: International Man of Mystery'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'One million dollars!', 'Austin Powers: International Man of Mystery', 1997, 'Dr. Evil', 'Mike Myers', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'One million dollars!' and movie_title = 'Austin Powers: International Man of Mystery'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Alrighty then!', 'Ace Ventura: Pet Detective', 1994, 'Ace Ventura', 'Jim Carrey', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Alrighty then!' and movie_title = 'Ace Ventura: Pet Detective'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'So you''re telling me there''s a chance.', 'Dumb and Dumber', 1994, 'Lloyd Christmas', 'Jim Carrey', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'So you''re telling me there''s a chance.' and movie_title = 'Dumb and Dumber'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Somebody stop me!', 'The Mask', 1994, 'Stanley Ipkiss', 'Jim Carrey', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Somebody stop me!' and movie_title = 'The Mask'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Meet me in Montauk.', 'Eternal Sunshine of the Spotless Mind', 2004, 'Clementine Kruczynski', 'Kate Winslet', '{"romantic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Meet me in Montauk.' and movie_title = 'Eternal Sunshine of the Spotless Mind'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s a Cinderella story.', 'Caddyshack', 1980, 'Carl Spackler', 'Bill Murray', '{"funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s a Cinderella story.' and movie_title = 'Caddyshack'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'So I got that goin'' for me, which is nice.', 'Caddyshack', 1980, 'Carl Spackler', 'Bill Murray', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'So I got that goin'' for me, which is nice.' and movie_title = 'Caddyshack'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Toga! Toga!', 'National Lampoon''s Animal House', 1978, 'John Blutarsky', 'John Belushi', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Toga! Toga!' and movie_title = 'National Lampoon''s Animal House'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Was it over when the Germans bombed Pearl Harbor?', 'National Lampoon''s Animal House', 1978, 'John Blutarsky', 'John Belushi', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Was it over when the Germans bombed Pearl Harbor?' and movie_title = 'National Lampoon''s Animal House'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I live my life a quarter mile at a time.', 'The Fast and the Furious', 2001, 'Dominic Toretto', 'Vin Diesel', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I live my life a quarter mile at a time.' and movie_title = 'The Fast and the Furious'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Talk to me, Goose.', 'Top Gun', 1986, 'Pete Mitchell', 'Tom Cruise', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Talk to me, Goose.' and movie_title = 'Top Gun'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Did you order the Code Red?!', 'A Few Good Men', 1992, 'Daniel Kaffee', 'Tom Cruise', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Did you order the Code Red?!' and movie_title = 'A Few Good Men'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Failure is not an option.', 'Apollo 13', 1995, 'Gene Kranz', 'Ed Harris', '{"inspirational","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Failure is not an option.' and movie_title = 'Apollo 13'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m going to have to science the shit out of this.', 'The Martian', 2015, 'Mark Watney', 'Matt Damon', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m going to have to science the shit out of this.' and movie_title = 'The Martian'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'What''s in the box?', 'Se7en', 1995, 'David Mills', 'Brad Pitt', '{"dramatic","tense"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'What''s in the box?' and movie_title = 'Se7en'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I have to return some videotapes.', 'American Psycho', 2000, 'Patrick Bateman', 'Christian Bale', '{"cold","dark"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I have to return some videotapes.' and movie_title = 'American Psycho'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Are you gonna bark all day, little doggie, or are you gonna bite?', 'Reservoir Dogs', 1992, 'Mr. Blonde', 'Michael Madsen', '{"threatening"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Are you gonna bark all day, little doggie, or are you gonna bite?' and movie_title = 'Reservoir Dogs'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Were you rushing or were you dragging?', 'Whiplash', 2014, 'Terence Fletcher', 'J.K. Simmons', '{"tense"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Were you rushing or were you dragging?' and movie_title = 'Whiplash'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Drop the The. Just Facebook. It''s cleaner.', 'The Social Network', 2010, 'Sean Parker', 'Justin Timberlake', '{"witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Drop the The. Just Facebook. It''s cleaner.' and movie_title = 'The Social Network'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Sell me this pen.', 'The Wolf of Wall Street', 2013, 'Jordan Belfort', 'Leonardo DiCaprio', '{"sarcastic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Sell me this pen.' and movie_title = 'The Wolf of Wall Street'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Attitude reflects leadership.', 'Remember the Titans', 2000, 'Herman Boone', 'Denzel Washington', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Attitude reflects leadership.' and movie_title = 'Remember the Titans'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Follow the money.', 'All the President''s Men', 1976, 'Deep Throat', 'Hal Holbrook', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Follow the money.' and movie_title = 'All the President''s Men'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'But ya are, Blanche! Ya are!', 'What Ever Happened to Baby Jane?', 1962, 'Jane Hudson', 'Bette Davis', '{"dramatic","eerie"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'But ya are, Blanche! Ya are!' and movie_title = 'What Ever Happened to Baby Jane?'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Don''t let''s ask for the moon. We have the stars.', 'Now, Voyager', 1942, 'Jerry Durrance', 'Paul Henreid', '{"romantic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Don''t let''s ask for the moon. We have the stars.' and movie_title = 'Now, Voyager'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m Batman.', 'Batman', 1989, 'Batman', 'Michael Keaton', '{"dramatic","cool"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m Batman.' and movie_title = 'Batman'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Have you ever danced with the devil in the pale moonlight?', 'Batman', 1989, 'Joker', 'Jack Nicholson', '{"threatening"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Have you ever danced with the devil in the pale moonlight?' and movie_title = 'Batman'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Khaaan!', 'Star Trek II: The Wrath of Khan', 1982, 'James T. Kirk', 'William Shatner', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Khaaan!' and movie_title = 'Star Trek II: The Wrath of Khan'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The needs of the many outweigh the needs of the few.', 'Star Trek II: The Wrath of Khan', 1982, 'Spock', 'Leonard Nimoy', '{"dramatic","inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The needs of the many outweigh the needs of the few.' and movie_title = 'Star Trek II: The Wrath of Khan'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Live long and prosper.', 'Star Trek II: The Wrath of Khan', 1982, 'Spock', 'Leonard Nimoy', '{"wholesome"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Live long and prosper.' and movie_title = 'Star Trek II: The Wrath of Khan'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I have been and always shall be your friend.', 'Star Trek II: The Wrath of Khan', 1982, 'Spock', 'Leonard Nimoy', '{"wholesome","dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I have been and always shall be your friend.' and movie_title = 'Star Trek II: The Wrath of Khan'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Pop quiz, hotshot.', 'Speed', 1994, 'Howard Payne', 'Dennis Hopper', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Pop quiz, hotshot.' and movie_title = 'Speed'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Vaya con Dios.', 'Point Break', 1991, 'Bodhi', 'Patrick Swayze', '{"cool"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Vaya con Dios.' and movie_title = 'Point Break'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'By Grabthar''s hammer, by the sons of Warvan, you shall be avenged.', 'Galaxy Quest', 1999, 'Alexander Dane', 'Alan Rickman', '{"funny","dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'By Grabthar''s hammer, by the sons of Warvan, you shall be avenged.' and movie_title = 'Galaxy Quest'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Swing away, Merrill.', 'Signs', 2002, 'Graham Hess', 'Mel Gibson', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Swing away, Merrill.' and movie_title = 'Signs'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I am the Third Revelation!', 'There Will Be Blood', 2007, 'Daniel Plainview', 'Daniel Day-Lewis', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I am the Third Revelation!' and movie_title = 'There Will Be Blood'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s a hell of a thing, killing a man.', 'Unforgiven', 1992, 'Will Munny', 'Clint Eastwood', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s a hell of a thing, killing a man.' and movie_title = 'Unforgiven'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'This is heavy.', 'Back to the Future', 1985, 'Marty McFly', 'Michael J. Fox', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'This is heavy.' and movie_title = 'Back to the Future'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'This is my house. I have to defend it.', 'Home Alone', 1990, 'Kevin McCallister', 'Macaulay Culkin', '{"funny","defiant"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'This is my house. I have to defend it.' and movie_title = 'Home Alone'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Long live the king.', 'The Lion King', 1994, 'Scar', 'Jeremy Irons', '{"threatening","dark"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Long live the king.' and movie_title = 'The Lion King'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Oh yes, the past can hurt.', 'The Lion King', 1994, 'Rafiki', 'Robert Guillaume', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Oh yes, the past can hurt.' and movie_title = 'The Lion King'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Free your mind.', 'The Matrix', 1999, 'Morpheus', 'Laurence Fishburne', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Free your mind.' and movie_title = 'The Matrix'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I am Jack''s complete lack of surprise.', 'Fight Club', 1999, 'The Narrator', 'Edward Norton', '{"dry"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I am Jack''s complete lack of surprise.' and movie_title = 'Fight Club'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Why do we fall, sir? So that we can learn to pick ourselves up.', 'Batman Begins', 2005, 'Alfred Pennyworth', 'Michael Caine', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Why do we fall, sir? So that we can learn to pick ourselves up.' and movie_title = 'Batman Begins'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Don''t push it.', 'Beverly Hills Cop', 1984, 'Axel Foley', 'Eddie Murphy', '{"funny","cool"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Don''t push it.' and movie_title = 'Beverly Hills Cop'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I am looking for a girl with a boyfriend named Darryl.', 'Coming to America', 1988, 'Akeem', 'Eddie Murphy', '{"funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I am looking for a girl with a boyfriend named Darryl.' and movie_title = 'Coming to America'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Hoo-ah!', 'Scent of a Woman', 1992, 'Frank Slade', 'Al Pacino', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Hoo-ah!' and movie_title = 'Scent of a Woman'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You never got me down, Ray!', 'Raging Bull', 1980, 'Jake LaMotta', 'Robert De Niro', '{"defiant"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You never got me down, Ray!' and movie_title = 'Raging Bull'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m the guy who does his job. You must be the other guy.', 'The Departed', 2006, 'Dignam', 'Mark Wahlberg', '{"sarcastic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m the guy who does his job. You must be the other guy.' and movie_title = 'The Departed'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Don''t let yourself get attached to anything you are not willing to walk out on in 30 seconds flat if you feel the heat around the corner.', 'Heat', 1995, 'Neil McCauley', 'Robert De Niro', '{"cold"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Don''t let yourself get attached to anything you are not willing to walk out on in 30 seconds flat if you feel the heat around the corner.' and movie_title = 'Heat'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Easy, miss. I''ve got you.', 'Superman', 1978, 'Superman', 'Christopher Reeve', '{"wholesome"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Easy, miss. I''ve got you.' and movie_title = 'Superman'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'General, would you care to step outside?', 'Superman II', 1980, 'General Zod', 'Terence Stamp', '{"threatening"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'General, would you care to step outside?' and movie_title = 'Superman II'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'That belongs in a museum!', 'Indiana Jones and the Last Crusade', 1989, 'Indiana Jones', 'Harrison Ford', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'That belongs in a museum!' and movie_title = 'Indiana Jones and the Last Crusade'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Fortune and glory, kid. Fortune and glory.', 'Indiana Jones and the Temple of Doom', 1984, 'Indiana Jones', 'Harrison Ford', '{"witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Fortune and glory, kid. Fortune and glory.' and movie_title = 'Indiana Jones and the Temple of Doom'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m not bad. I''m just drawn that way.', 'Who Framed Roger Rabbit', 1988, 'Jessica Rabbit', 'Kathleen Turner', '{"witty"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m not bad. I''m just drawn that way.' and movie_title = 'Who Framed Roger Rabbit'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''ll never let go, Jack. I''ll never let go.', 'Titanic', 1997, 'Rose DeWitt Bukater', 'Kate Winslet', '{"romantic","dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''ll never let go, Jack. I''ll never let go.' and movie_title = 'Titanic'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You jump, I jump, right?', 'Titanic', 1997, 'Jack Dawson', 'Leonardo DiCaprio', '{"romantic","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You jump, I jump, right?' and movie_title = 'Titanic'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Promise me you''ll survive.', 'Titanic', 1997, 'Jack Dawson', 'Leonardo DiCaprio', '{"romantic","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Promise me you''ll survive.' and movie_title = 'Titanic'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Life is a banquet, and most poor suckers are starving to death!', 'Auntie Mame', 1958, 'Mame Dennis', 'Rosalind Russell', '{"inspirational","funny"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Life is a banquet, and most poor suckers are starving to death!' and movie_title = 'Auntie Mame'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'As God is my witness, I''ll never be hungry again.', 'Gone with the Wind', 1939, 'Scarlett O''Hara', 'Vivien Leigh', '{"dramatic","defiant"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'As God is my witness, I''ll never be hungry again.' and movie_title = 'Gone with the Wind'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I don''t know nothin'' ''bout birthin'' no babies!', 'Gone with the Wind', 1939, 'Prissy', 'Butterfly McQueen', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I don''t know nothin'' ''bout birthin'' no babies!' and movie_title = 'Gone with the Wind'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I guess you guys aren''t ready for that yet. But your kids are gonna love it.', 'Back to the Future', 1985, 'Marty McFly', 'Michael J. Fox', '{"funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I guess you guys aren''t ready for that yet. But your kids are gonna love it.' and movie_title = 'Back to the Future'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Sanctuary! Sanctuary!', 'The Hunchback of Notre Dame', 1939, 'Quasimodo', 'Charles Laughton', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Sanctuary! Sanctuary!' and movie_title = 'The Hunchback of Notre Dame'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Every time a bell rings, an angel gets his wings.', 'It''s a Wonderful Life', 1946, 'Zuzu Bailey', 'Karolyn Grimes', '{"wholesome"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Every time a bell rings, an angel gets his wings.' and movie_title = 'It''s a Wonderful Life'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'No man is a failure who has friends.', 'It''s a Wonderful Life', 1946, 'Clarence Odbody', 'Henry Travers', '{"wholesome","inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'No man is a failure who has friends.' and movie_title = 'It''s a Wonderful Life'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You''re tearing me apart!', 'Rebel Without a Cause', 1955, 'Jim Stark', 'James Dean', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You''re tearing me apart!' and movie_title = 'Rebel Without a Cause'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s not easy to stand alone against the ridicule of others.', '12 Angry Men', 1957, 'Juror 9', 'Joseph Sweeney', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s not easy to stand alone against the ridicule of others.' and movie_title = '12 Angry Men'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Mother isn''t quite herself today.', 'Psycho', 1960, 'Norman Bates', 'Anthony Perkins', '{"eerie"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Mother isn''t quite herself today.' and movie_title = 'Psycho'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You never really understand a person until you consider things from his point of view.', 'To Kill a Mockingbird', 1962, 'Atticus Finch', 'Gregory Peck', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You never really understand a person until you consider things from his point of view.' and movie_title = 'To Kill a Mockingbird'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Remember it was a sin to kill a mockingbird.', 'To Kill a Mockingbird', 1962, 'Atticus Finch', 'Gregory Peck', '{"wholesome"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Remember it was a sin to kill a mockingbird.' and movie_title = 'To Kill a Mockingbird'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Do you expect me to talk?', 'Goldfinger', 1964, 'James Bond', 'Sean Connery', '{"cool"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Do you expect me to talk?' and movie_title = 'Goldfinger'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'No, Mr. Bond, I expect you to die.', 'Goldfinger', 1964, 'Auric Goldfinger', 'Gert Fröbe', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'No, Mr. Bond, I expect you to die.' and movie_title = 'Goldfinger'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'What a dump.', 'Who''s Afraid of Virginia Woolf?', 1966, 'Martha', 'Elizabeth Taylor', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'What a dump.' and movie_title = 'Who''s Afraid of Virginia Woolf?'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'When you have to shoot, shoot. Don''t talk.', 'The Good, the Bad and the Ugly', 1966, 'Tuco', 'Eli Wallach', '{"dry"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'When you have to shoot, shoot. Don''t talk.' and movie_title = 'The Good, the Bad and the Ugly'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Sometimes nothin'' can be a real cool hand.', 'Cool Hand Luke', 1967, 'Luke Jackson', 'Paul Newman', '{"dry"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Sometimes nothin'' can be a real cool hand.' and movie_title = 'Cool Hand Luke'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I want to say one word to you. Just one word. Plastics.', 'The Graduate', 1967, 'Mr. McGuire', 'Walter Brooke', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I want to say one word to you. Just one word. Plastics.' and movie_title = 'The Graduate'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'We rob banks!', 'Bonnie and Clyde', 1967, 'Bonnie Parker', 'Faye Dunaway', '{"cool"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'We rob banks!' and movie_title = 'Bonnie and Clyde'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Use the Force, Luke.', 'Star Wars', 1977, 'Obi-Wan Kenobi', 'Alec Guinness', '{"inspirational"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Use the Force, Luke.' and movie_title = 'Star Wars'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I have a very bad feeling about this.', 'Star Wars', 1977, 'Luke Skywalker', 'Mark Hamill', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I have a very bad feeling about this.' and movie_title = 'Star Wars'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The Force will be with you. Always.', 'Star Wars', 1977, 'Obi-Wan Kenobi', 'Alec Guinness', '{"hopeful"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The Force will be with you. Always.' and movie_title = 'Star Wars'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Laugh it up, fuzzball.', 'Star Wars: The Empire Strikes Back', 1980, 'Han Solo', 'Harrison Ford', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Laugh it up, fuzzball.' and movie_title = 'Star Wars: The Empire Strikes Back'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Search your feelings, you know it to be true.', 'Star Wars: The Empire Strikes Back', 1980, 'Darth Vader', 'James Earl Jones', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Search your feelings, you know it to be true.' and movie_title = 'Star Wars: The Empire Strikes Back'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''ll never turn to the Dark Side.', 'Star Wars: Return of the Jedi', 1983, 'Luke Skywalker', 'Mark Hamill', '{"defiant"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''ll never turn to the Dark Side.' and movie_title = 'Star Wars: Return of the Jedi'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'For Frodo.', 'The Lord of the Rings: The Return of the King', 2003, 'Aragorn', 'Viggo Mortensen', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'For Frodo.' and movie_title = 'The Lord of the Rings: The Return of the King'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Even the smallest person can change the course of the future.', 'The Lord of the Rings: The Fellowship of the Ring', 2001, 'Galadriel', 'Cate Blanchett', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Even the smallest person can change the course of the future.' and movie_title = 'The Lord of the Rings: The Fellowship of the Ring'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'All we have to decide is what to do with the time that is given us.', 'The Lord of the Rings: The Fellowship of the Ring', 2001, 'Gandalf', 'Ian McKellen', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'All we have to decide is what to do with the time that is given us.' and movie_title = 'The Lord of the Rings: The Fellowship of the Ring'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I am no man.', 'The Lord of the Rings: The Return of the King', 2003, 'Eowyn', 'Miranda Otto', '{"defiant"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I am no man.' and movie_title = 'The Lord of the Rings: The Return of the King'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I would have followed you, my brother. My captain. My king.', 'The Lord of the Rings: The Fellowship of the Ring', 2001, 'Boromir', 'Sean Bean', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I would have followed you, my brother. My captain. My king.' and movie_title = 'The Lord of the Rings: The Fellowship of the Ring'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It is our choices, Harry, that show what we truly are, far more than our abilities.', 'Harry Potter and the Chamber of Secrets', 2002, 'Albus Dumbledore', 'Richard Harris', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It is our choices, Harry, that show what we truly are, far more than our abilities.' and movie_title = 'Harry Potter and the Chamber of Secrets'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Mischief managed.', 'Harry Potter and the Prisoner of Azkaban', 2004, 'Harry Potter', 'Daniel Radcliffe', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Mischief managed.' and movie_title = 'Harry Potter and the Prisoner of Azkaban'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Expecto Patronum!', 'Harry Potter and the Prisoner of Azkaban', 2004, 'Harry Potter', 'Daniel Radcliffe', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Expecto Patronum!' and movie_title = 'Harry Potter and the Prisoner of Azkaban'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Dobby is free!', 'Harry Potter and the Chamber of Secrets', 2002, 'Dobby', 'Toby Jones', '{"wholesome","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Dobby is free!' and movie_title = 'Harry Potter and the Chamber of Secrets'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'On your left.', 'Captain America: The Winter Soldier', 2014, 'Steve Rogers', 'Chris Evans', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'On your left.' and movie_title = 'Captain America: The Winter Soldier'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Language!', 'Avengers: Age of Ultron', 2015, 'Steve Rogers', 'Chris Evans', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Language!' and movie_title = 'Avengers: Age of Ultron'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Hail Hydra.', 'Captain America: The Winter Soldier', 2014, 'Jasper Sitwell', 'Maximiliano Hernandez', '{"threatening"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Hail Hydra.' and movie_title = 'Captain America: The Winter Soldier'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'This city deserves a better class of criminal.', 'The Dark Knight', 2008, 'Joker', 'Heath Ledger', '{"threatening","witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'This city deserves a better class of criminal.' and movie_title = 'The Dark Knight'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Madness is like gravity. All it takes is a little push.', 'The Dark Knight', 2008, 'Joker', 'Heath Ledger', '{"dark"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Madness is like gravity. All it takes is a little push.' and movie_title = 'The Dark Knight'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The night is darkest just before the dawn.', 'The Dark Knight', 2008, 'Harvey Dent', 'Aaron Eckhart', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The night is darkest just before the dawn.' and movie_title = 'The Dark Knight'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I believe in Harvey Dent.', 'The Dark Knight', 2008, 'Jim Gordon', 'Gary Oldman', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I believe in Harvey Dent.' and movie_title = 'The Dark Knight'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'He''s the hero Gotham deserves, but not the one it needs right now.', 'The Dark Knight', 2008, 'Jim Gordon', 'Gary Oldman', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'He''s the hero Gotham deserves, but not the one it needs right now.' and movie_title = 'The Dark Knight'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Introduce a little anarchy. Upset the established order, and everything becomes chaos.', 'The Dark Knight', 2008, 'Joker', 'Heath Ledger', '{"threatening"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Introduce a little anarchy. Upset the established order, and everything becomes chaos.' and movie_title = 'The Dark Knight'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You get what you fucking deserve!', 'Joker', 2019, 'Arthur Fleck', 'Joaquin Phoenix', '{"angry"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You get what you fucking deserve!' and movie_title = 'Joker'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Is it just me, or is it getting crazier out there?', 'Joker', 2019, 'Arthur Fleck', 'Joaquin Phoenix', '{"dark"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Is it just me, or is it getting crazier out there?' and movie_title = 'Joker'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'She always tells me to smile and put on a happy face.', 'Joker', 2019, 'Arthur Fleck', 'Joaquin Phoenix', '{"dark"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'She always tells me to smile and put on a happy face.' and movie_title = 'Joker'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I used to think that my life was a tragedy. But now I realize, it''s a comedy.', 'Joker', 2019, 'Arthur Fleck', 'Joaquin Phoenix', '{"dark","witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I used to think that my life was a tragedy. But now I realize, it''s a comedy.' and movie_title = 'Joker'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m shocked, shocked to find that gambling is going on in here!', 'Casablanca', 1942, 'Louis Renault', 'Claude Rains', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m shocked, shocked to find that gambling is going on in here!' and movie_title = 'Casablanca'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Lions and tigers and bears, oh my!', 'The Wizard of Oz', 1939, 'Dorothy Gale', 'Judy Garland', '{"funny","wonder"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Lions and tigers and bears, oh my!' and movie_title = 'The Wizard of Oz'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I am a Jedi, like my father before me.', 'Star Wars: Return of the Jedi', 1983, 'Luke Skywalker', 'Mark Hamill', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I am a Jedi, like my father before me.' and movie_title = 'Star Wars: Return of the Jedi'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s not personal, Sonny. It''s strictly business.', 'The Godfather', 1972, 'Michael Corleone', 'Al Pacino', '{"cold"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s not personal, Sonny. It''s strictly business.' and movie_title = 'The Godfather'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s alive!', 'Young Frankenstein', 1974, 'Frederick Frankenstein', 'Gene Wilder', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s alive!' and movie_title = 'Young Frankenstein'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Walk this way.', 'Young Frankenstein', 1974, 'Igor', 'Marty Feldman', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Walk this way.' and movie_title = 'Young Frankenstein'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Smile, you son of a bitch!', 'Jaws', 1975, 'Martin Brody', 'Roy Scheider', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Smile, you son of a bitch!' and movie_title = 'Jaws'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The power of Christ compels you!', 'The Exorcist', 1973, 'Father Merrin', 'Max von Sydow', '{"dramatic","eerie"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The power of Christ compels you!' and movie_title = 'The Exorcist'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It ain''t about how hard you hit. It''s about how hard you can get hit and keep moving forward.', 'Rocky Balboa', 2006, 'Rocky Balboa', 'Sylvester Stallone', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It ain''t about how hard you hit. It''s about how hard you can get hit and keep moving forward.' and movie_title = 'Rocky Balboa'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'We''re on a mission from God.', 'The Blues Brothers', 1980, 'Elwood Blues', 'Dan Aykroyd', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'We''re on a mission from God.' and movie_title = 'The Blues Brothers'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s 106 miles to Chicago, we''ve got a full tank of gas, half a pack of cigarettes, it''s dark, and we''re wearing sunglasses.', 'The Blues Brothers', 1980, 'Elwood Blues', 'Dan Aykroyd', '{"funny","cool"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s 106 miles to Chicago, we''ve got a full tank of gas, half a pack of cigarettes, it''s dark, and we''re wearing sunglasses.' and movie_title = 'The Blues Brothers'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Looks like I picked the wrong week to quit sniffing glue.', 'Airplane!', 1980, 'Steve McCroskey', 'Lloyd Bridges', '{"funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Looks like I picked the wrong week to quit sniffing glue.' and movie_title = 'Airplane!'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Redrum.', 'The Shining', 1980, 'Danny Torrance', 'Danny Lloyd', '{"eerie"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Redrum.' and movie_title = 'The Shining'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'All work and no play makes Jack a dull boy.', 'The Shining', 1980, 'Jack Torrance', 'Jack Nicholson', '{"eerie"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'All work and no play makes Jack a dull boy.' and movie_title = 'The Shining'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'They''re here.', 'Poltergeist', 1982, 'Carol Anne Freeling', 'Heather O''Rourke', '{"eerie"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'They''re here.' and movie_title = 'Poltergeist'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Too many notes.', 'Amadeus', 1984, 'Joseph II', 'Jeffrey Jones', '{"funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Too many notes.' and movie_title = 'Amadeus'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'We''re all pretty bizarre. Some of us are just better at hiding it, that''s all.', 'The Breakfast Club', 1985, 'Andrew Clark', 'Emilio Estevez', '{"witty"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'We''re all pretty bizarre. Some of us are just better at hiding it, that''s all.' and movie_title = 'The Breakfast Club'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Does Barry Manilow know that you raid his wardrobe?', 'The Breakfast Club', 1985, 'John Bender', 'Judd Nelson', '{"sarcastic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Does Barry Manilow know that you raid his wardrobe?' and movie_title = 'The Breakfast Club'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You''re not thinking fourth-dimensionally!', 'Back to the Future Part III', 1990, 'Doc Brown', 'Christopher Lloyd', '{"funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You''re not thinking fourth-dimensionally!' and movie_title = 'Back to the Future Part III'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Feed me!', 'Little Shop of Horrors', 1986, 'Audrey II', 'Levi Stubbs', '{"funny","eerie"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Feed me!' and movie_title = 'Little Shop of Horrors'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'That''s not a knife. That''s a knife.', 'Crocodile Dundee', 1986, 'Mick Dundee', 'Paul Hogan', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'That''s not a knife. That''s a knife.' and movie_title = 'Crocodile Dundee'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Hello, computer.', 'Star Trek IV: The Voyage Home', 1986, 'Scotty', 'James Doohan', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Hello, computer.' and movie_title = 'Star Trek IV: The Voyage Home'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Death cannot stop true love.', 'The Princess Bride', 1987, 'Westley', 'Cary Elwes', '{"romantic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Death cannot stop true love.' and movie_title = 'The Princess Bride'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Yippee-ki-yay, motherfucker.', 'Die Hard', 1988, 'John McClane', 'Bruce Willis', '{"defiant"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Yippee-ki-yay, motherfucker.' and movie_title = 'Die Hard'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Kmart sucks.', 'Rain Man', 1988, 'Raymond Babbitt', 'Dustin Hoffman', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Kmart sucks.' and movie_title = 'Rain Man'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Beetlejuice, Beetlejuice, Beetlejuice.', 'Beetlejuice', 1988, 'Lydia Deetz', 'Winona Ryder', '{"funny","eerie"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Beetlejuice, Beetlejuice, Beetlejuice.' and movie_title = 'Beetlejuice'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I have a head for business and a bod for sin.', 'Working Girl', 1988, 'Tess McGill', 'Melanie Griffith', '{"witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I have a head for business and a bod for sin.' and movie_title = 'Working Girl'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Is this heaven?', 'Field of Dreams', 1989, 'Ray Kinsella', 'Kevin Costner', '{"wonder"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Is this heaven?' and movie_title = 'Field of Dreams'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'No, it''s Iowa.', 'Field of Dreams', 1989, 'Shoeless Joe Jackson', 'Ray Liotta', '{"witty"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'No, it''s Iowa.' and movie_title = 'Field of Dreams'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'No ticket.', 'Indiana Jones and the Last Crusade', 1989, 'Henry Jones Sr.', 'Sean Connery', '{"funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'No ticket.' and movie_title = 'Indiana Jones and the Last Crusade'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Sweep the leg.', 'The Karate Kid', 1984, 'John Kreese', 'Martin Kove', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Sweep the leg.' and movie_title = 'The Karate Kid'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Snap out of it!', 'Moonstruck', 1987, 'Rose Castorini', 'Olympia Dukakis', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Snap out of it!' and movie_title = 'Moonstruck'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m not going to be ignored, Dan.', 'Fatal Attraction', 1987, 'Alex Forrest', 'Glenn Close', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m not going to be ignored, Dan.' and movie_title = 'Fatal Attraction'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Dead or alive, you''re coming with me.', 'RoboCop', 1987, 'RoboCop', 'Peter Weller', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Dead or alive, you''re coming with me.' and movie_title = 'RoboCop'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You can be my wingman anytime.', 'Top Gun', 1986, 'Iceman', 'Val Kilmer', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You can be my wingman anytime.' and movie_title = 'Top Gun'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Take me to bed or lose me forever.', 'Top Gun', 1986, 'Charlie', 'Kelly McGillis', '{"romantic","funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Take me to bed or lose me forever.' and movie_title = 'Top Gun'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I have always depended on the kindness of strangers.', 'A Streetcar Named Desire', 1951, 'Blanche DuBois', 'Vivien Leigh', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I have always depended on the kindness of strangers.' and movie_title = 'A Streetcar Named Desire'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I am big. It''s the pictures that got small.', 'Sunset Boulevard', 1950, 'Norma Desmond', 'Gloria Swanson', '{"dramatic","witty"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I am big. It''s the pictures that got small.' and movie_title = 'Sunset Boulevard'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'We didn''t need dialogue. We had faces.', 'Sunset Boulevard', 1950, 'Norma Desmond', 'Gloria Swanson', '{"witty"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'We didn''t need dialogue. We had faces.' and movie_title = 'Sunset Boulevard'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Paris is always a good idea.', 'Sabrina', 1995, 'Sabrina Fairchild', 'Julia Ormond', '{"romantic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Paris is always a good idea.' and movie_title = 'Sabrina'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Mrs. Robinson, you''re trying to seduce me. Aren''t you?', 'The Graduate', 1967, 'Benjamin Braddock', 'Dustin Hoffman', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Mrs. Robinson, you''re trying to seduce me. Aren''t you?' and movie_title = 'The Graduate'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Elaine! Elaine!', 'The Graduate', 1967, 'Benjamin Braddock', 'Dustin Hoffman', '{"romantic","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Elaine! Elaine!' and movie_title = 'The Graduate'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'She''s my sister and my daughter!', 'Chinatown', 1974, 'Evelyn Mulwray', 'Faye Dunaway', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'She''s my sister and my daughter!' and movie_title = 'Chinatown'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You''re no crazier than the average asshole out walking around on the streets.', 'One Flew Over the Cuckoo''s Nest', 1975, 'Randle McMurphy', 'Jack Nicholson', '{"defiant"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You''re no crazier than the average asshole out walking around on the streets.' and movie_title = 'One Flew Over the Cuckoo''s Nest'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Love is too weak a word.', 'Annie Hall', 1977, 'Alvy Singer', 'Woody Allen', '{"romantic","funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Love is too weak a word.' and movie_title = 'Annie Hall'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I like to watch.', 'Being There', 1979, 'Chance', 'Peter Sellers', '{"funny","eerie"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I like to watch.' and movie_title = 'Being There'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'As long as the roots are not severed, all is well. And all will be well in the garden.', 'Being There', 1979, 'Chance', 'Peter Sellers', '{"wholesome"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'As long as the roots are not severed, all is well. And all will be well in the garden.' and movie_title = 'Being There'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''d rather have thirty minutes of wonderful than a lifetime of nothing special.', 'Terms of Endearment', 1983, 'Aurora Greenway', 'Shirley MacLaine', '{"romantic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''d rather have thirty minutes of wonderful than a lifetime of nothing special.' and movie_title = 'Terms of Endearment'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Men and women can''t be friends.', 'When Harry Met Sally...', 1989, 'Harry Burns', 'Billy Crystal', '{"witty"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Men and women can''t be friends.' and movie_title = 'When Harry Met Sally...'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Carpe diem. Seize the day, boys. Make your lives extraordinary.', 'Dead Poets Society', 1989, 'John Keating', 'Robin Williams', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Carpe diem. Seize the day, boys. Make your lives extraordinary.' and movie_title = 'Dead Poets Society'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'They''re coming to get you, Barbara.', 'Night of the Living Dead', 1968, 'Johnny', 'Russell Streiner', '{"eerie"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'They''re coming to get you, Barbara.' and movie_title = 'Night of the Living Dead'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Now I want you to remember that no bastard ever won a war by dying for his country.', 'Patton', 1970, 'George S. Patton', 'George C. Scott', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Now I want you to remember that no bastard ever won a war by dying for his country.' and movie_title = 'Patton'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I know it was you, Fredo. You broke my heart.', 'The Godfather Part II', 1974, 'Michael Corleone', 'Al Pacino', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I know it was you, Fredo. You broke my heart.' and movie_title = 'The Godfather Part II'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Abby Normal.', 'Young Frankenstein', 1974, 'Igor', 'Marty Feldman', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Abby Normal.' and movie_title = 'Young Frankenstein'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You''ve got me? Who''s got you?', 'Superman', 1978, 'Lois Lane', 'Margot Kidder', '{"witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You''ve got me? Who''s got you?' and movie_title = 'Superman'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'This is Ripley, last survivor of the Nostromo, signing off.', 'Alien', 1979, 'Ellen Ripley', 'Sigourney Weaver', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'This is Ripley, last survivor of the Nostromo, signing off.' and movie_title = 'Alien'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Be the ball.', 'Caddyshack', 1980, 'Ty Webb', 'Chevy Chase', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Be the ball.' and movie_title = 'Caddyshack'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I believe God made me for a purpose, but he also made me fast.', 'Chariots of Fire', 1981, 'Eric Liddell', 'Ian Charleson', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I believe God made me for a purpose, but he also made me fast.' and movie_title = 'Chariots of Fire'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Go into the light.', 'Poltergeist', 1982, 'Tangina Barrons', 'Zelda Rubinstein', '{"eerie"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Go into the light.' and movie_title = 'Poltergeist'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'An eye for an eye only ends up making the whole world blind.', 'Gandhi', 1982, 'Gandhi', 'Ben Kingsley', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'An eye for an eye only ends up making the whole world blind.' and movie_title = 'Gandhi'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Man who catch fly with chopstick accomplish anything.', 'The Karate Kid', 1984, 'Mr. Miyagi', 'Pat Morita', '{"wholesome","funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Man who catch fly with chopstick accomplish anything.' and movie_title = 'The Karate Kid'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'These go to eleven.', 'This Is Spinal Tap', 1984, 'Nigel Tufnel', 'Christopher Guest', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'These go to eleven.' and movie_title = 'This Is Spinal Tap'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I had a farm in Africa, at the foot of the Ngong Hills.', 'Out of Africa', 1985, 'Karen Blixen', 'Meryl Streep', '{"romantic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I had a farm in Africa, at the foot of the Ngong Hills.' and movie_title = 'Out of Africa'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I never had any friends later on like the ones I had when I was twelve.', 'Stand by Me', 1986, 'Gordie Lachance', 'Richard Dreyfuss', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I never had any friends later on like the ones I had when I was twelve.' and movie_title = 'Stand by Me'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'We did not fight the enemy. We fought ourselves.', 'Platoon', 1986, 'Chris Taylor', 'Charlie Sheen', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'We did not fight the enemy. We fought ourselves.' and movie_title = 'Platoon'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The heart wants what it wants.', 'Hannah and Her Sisters', 1986, 'Mickey Sachs', 'Woody Allen', '{"romantic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The heart wants what it wants.' and movie_title = 'Hannah and Her Sisters'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m too old for this shit.', 'Lethal Weapon', 1987, 'Roger Murtaugh', 'Danny Glover', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m too old for this shit.' and movie_title = 'Lethal Weapon'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Don''t call me Junior.', 'Indiana Jones and the Last Crusade', 1989, 'Indiana Jones', 'Harrison Ford', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Don''t call me Junior.' and movie_title = 'Indiana Jones and the Last Crusade'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m your number one fan.', 'Misery', 1990, 'Annie Wilkes', 'Kathy Bates', '{"eerie"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m your number one fan.' and movie_title = 'Misery'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Party on, Wayne.', 'Wayne''s World', 1992, 'Wayne Campbell', 'Mike Myers', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Party on, Wayne.' and movie_title = 'Wayne''s World'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'We''re not worthy!', 'Wayne''s World', 1992, 'Wayne Campbell', 'Mike Myers', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'We''re not worthy!' and movie_title = 'Wayne''s World'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'There''s no crying in baseball!', 'A League of Their Own', 1992, 'Jimmy Dugan', 'Tom Hanks', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'There''s no crying in baseball!' and movie_title = 'A League of Their Own'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The ballot or the bullet.', 'Malcolm X', 1992, 'Malcolm X', 'Denzel Washington', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The ballot or the bullet.' and movie_title = 'Malcolm X'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I have crossed oceans of time to find you.', 'Bram Stoker''s Dracula', 1992, 'Dracula', 'Gary Oldman', '{"romantic","dark"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I have crossed oceans of time to find you.' and movie_title = 'Bram Stoker''s Dracula'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Stay alive. I will find you.', 'The Last of the Mohicans', 1992, 'Hawkeye', 'Daniel Day-Lewis', '{"romantic","dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Stay alive. I will find you.' and movie_title = 'The Last of the Mohicans'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Coffee''s for closers only.', 'Glengarry Glen Ross', 1992, 'Blake', 'Alec Baldwin', '{"aggressive"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Coffee''s for closers only.' and movie_title = 'Glengarry Glen Ross'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'A-B-C. A-always, B-be, C-closing. Always be closing.', 'Glengarry Glen Ross', 1992, 'Blake', 'Alec Baldwin', '{"aggressive"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'A-B-C. A-always, B-be, C-closing. Always be closing.' and movie_title = 'Glengarry Glen Ross'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m in the dark here!', 'Scent of a Woman', 1992, 'Frank Slade', 'Al Pacino', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m in the dark here!' and movie_title = 'Scent of a Woman'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Merry Christmas, ya filthy animal.', 'Home Alone 2: Lost in New York', 1992, 'Kevin McCallister', 'Macaulay Culkin', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Merry Christmas, ya filthy animal.' and movie_title = 'Home Alone 2: Lost in New York'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Alright, alright, alright.', 'Dazed and Confused', 1993, 'David Wooderson', 'Matthew McConaughey', '{"funny","cool"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Alright, alright, alright.' and movie_title = 'Dazed and Confused'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You''re killing me, Smalls!', 'The Sandlot', 1993, 'Hamilton Porter', 'Patrick Renna', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You''re killing me, Smalls!' and movie_title = 'The Sandlot'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Heroes get remembered, but legends never die.', 'The Sandlot', 1993, 'Babe Ruth', 'Art LaFleur', '{"inspirational"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Heroes get remembered, but legends never die.' and movie_title = 'The Sandlot'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I didn''t kill my wife.', 'The Fugitive', 1993, 'Richard Kimble', 'Harrison Ford', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I didn''t kill my wife.' and movie_title = 'The Fugitive'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s alive! It''s alive!', 'Frankenstein', 1931, 'Henry Frankenstein', 'Colin Clive', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s alive! It''s alive!' and movie_title = 'Frankenstein'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It was Beauty killed the Beast.', 'King Kong', 1933, 'Carl Denham', 'Robert Armstrong', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It was Beauty killed the Beast.' and movie_title = 'King Kong'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I never drink... wine.', 'Dracula', 1931, 'Count Dracula', 'Bela Lugosi', '{"eerie"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I never drink... wine.' and movie_title = 'Dracula'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m Spartacus!', 'Spartacus', 1960, 'Spartacus', 'Kirk Douglas', '{"defiant"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m Spartacus!' and movie_title = 'Spartacus'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Mein Führer! I can walk!', 'Dr. Strangelove', 1964, 'Dr. Strangelove', 'Peter Sellers', '{"funny","dark"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Mein Führer! I can walk!' and movie_title = 'Dr. Strangelove'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Shut up and deal.', 'The Apartment', 1960, 'Fran Kubelik', 'Shirley MacLaine', '{"romantic","witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Shut up and deal.' and movie_title = 'The Apartment'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Madness... madness.', 'The Bridge on the River Kwai', 1957, 'Major Clipton', 'James Donald', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Madness... madness.' and movie_title = 'The Bridge on the River Kwai'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I want to live again!', 'It''s a Wonderful Life', 1946, 'George Bailey', 'James Stewart', '{"dramatic","wholesome"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I want to live again!' and movie_title = 'It''s a Wonderful Life'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'We blew it.', 'Easy Rider', 1969, 'Wyatt', 'Peter Fonda', '{"dramatic"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'We blew it.' and movie_title = 'Easy Rider'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Fill your hand, you son of a bitch!', 'True Grit', 1969, 'Rooster Cogburn', 'John Wayne', '{"threatening"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Fill your hand, you son of a bitch!' and movie_title = 'True Grit'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Viddy well, little brother. Viddy well.', 'A Clockwork Orange', 1971, 'Alex DeLarge', 'Malcolm McDowell', '{"dark"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Viddy well, little brother. Viddy well.' and movie_title = 'A Clockwork Orange'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Did you ever pick your feet in Poughkeepsie?', 'The French Connection', 1971, 'Popeye Doyle', 'Gene Hackman', '{"funny"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Did you ever pick your feet in Poughkeepsie?' and movie_title = 'The French Connection'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I think people should mate for life, like pigeons or Catholics.', 'Manhattan', 1979, 'Isaac Davis', 'Woody Allen', '{"witty"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I think people should mate for life, like pigeons or Catholics.' and movie_title = 'Manhattan'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'This is important.', 'Close Encounters of the Third Kind', 1977, 'Roy Neary', 'Richard Dreyfuss', '{"wonder"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'This is important.' and movie_title = 'Close Encounters of the Third Kind'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I was a better man with you as a woman than I ever was with a woman as a man.', 'Tootsie', 1982, 'Michael Dorsey', 'Dustin Hoffman', '{"funny","romantic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I was a better man with you as a woman than I ever was with a woman as a man.' and movie_title = 'Tootsie'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Never feed him after midnight.', 'Gremlins', 1984, 'Randall Peltzer', 'Hoyt Axton', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Never feed him after midnight.' and movie_title = 'Gremlins'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Dogs and cats living together! Mass hysteria!', 'Ghostbusters', 1984, 'Peter Venkman', 'Bill Murray', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Dogs and cats living together! Mass hysteria!' and movie_title = 'Ghostbusters'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Phenomenal cosmic powers! Itty bitty living space!', 'Aladdin', 1992, 'Genie', 'Robin Williams', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Phenomenal cosmic powers! Itty bitty living space!' and movie_title = 'Aladdin'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'People will come, Ray.', 'Field of Dreams', 1989, 'Terence Mann', 'James Earl Jones', '{"wonder","inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'People will come, Ray.' and movie_title = 'Field of Dreams'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Always do the right thing.', 'Do the Right Thing', 1989, 'Da Mayor', 'Ossie Davis', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Always do the right thing.' and movie_title = 'Do the Right Thing'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Say ''what'' again!', 'Pulp Fiction', 1994, 'Jules Winnfield', 'Samuel L. Jackson', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Say ''what'' again!' and movie_title = 'Pulp Fiction'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'English, motherfucker, do you speak it?', 'Pulp Fiction', 1994, 'Jules Winnfield', 'Samuel L. Jackson', '{"threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'English, motherfucker, do you speak it?' and movie_title = 'Pulp Fiction'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The greatest trick the devil ever pulled was convincing the world he didn''t exist.', 'The Usual Suspects', 1995, 'Roger ''Verbal'' Kint', 'Kevin Spacey', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The greatest trick the devil ever pulled was convincing the world he didn''t exist.' and movie_title = 'The Usual Suspects'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I believe you have my stapler.', 'Office Space', 1999, 'Milton Waddams', 'Stephen Root', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I believe you have my stapler.' and movie_title = 'Office Space'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'This one time, at band camp.', 'American Pie', 1999, 'Michelle Flaherty', 'Alyson Hannigan', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'This one time, at band camp.' and movie_title = 'American Pie'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Wilson!', 'Cast Away', 2000, 'Chuck Noland', 'Tom Hanks', '{"dramatic"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Wilson!' and movie_title = 'Cast Away'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Fish are friends, not food.', 'Finding Nemo', 2003, 'Bruce', 'Barry Humphries', '{"funny","wholesome"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Fish are friends, not food.' and movie_title = 'Finding Nemo'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Santa! Oh my god! Santa''s coming! I know him!', 'Elf', 2003, 'Buddy', 'Will Ferrell', '{"funny","wholesome"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Santa! Oh my god! Santa''s coming! I know him!' and movie_title = 'Elf'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'To me, you are perfect.', 'Love Actually', 2003, 'Mark', 'Andrew Lincoln', '{"romantic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'To me, you are perfect.' and movie_title = 'Love Actually'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Wiggle your big toe.', 'Kill Bill: Vol. 1', 2003, 'Bill', 'David Carradine', '{"tense"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Wiggle your big toe.' and movie_title = 'Kill Bill: Vol. 1'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m not drinking any fucking merlot!', 'Sideways', 2004, 'Miles Raymond', 'Paul Giamatti', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m not drinking any fucking merlot!' and movie_title = 'Sideways'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Are you watching closely?', 'The Prestige', 2006, 'Cutter', 'Michael Caine', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Are you watching closely?' and movie_title = 'The Prestige'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Squirrel!', 'Up', 2009, 'Dug', 'Bob Peterson', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Squirrel!' and movie_title = 'Up'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'So long, partner.', 'Toy Story 3', 2010, 'Woody', 'Tom Hanks', '{"wholesome","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'So long, partner.' and movie_title = 'Toy Story 3'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'How can you not be romantic about baseball?', 'Moneyball', 2011, 'Billy Beane', 'Brad Pitt', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'How can you not be romantic about baseball?' and movie_title = 'Moneyball'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The D is silent.', 'Django Unchained', 2012, 'Django', 'Jamie Foxx', '{"cool"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The D is silent.' and movie_title = 'Django Unchained'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Sometimes the old ways are the best.', 'Skyfall', 2012, 'Eve', 'Naomie Harris', '{"witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Sometimes the old ways are the best.' and movie_title = 'Skyfall'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Argo fuck yourself.', 'Argo', 2012, 'Tony Mendez', 'Ben Affleck', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Argo fuck yourself.' and movie_title = 'Argo'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Dance off, bro!', 'Guardians of the Galaxy', 2014, 'Star-Lord', 'Chris Pratt', '{"funny"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Dance off, bro!' and movie_title = 'Guardians of the Galaxy'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Shall we play a game?', 'WarGames', 1983, 'Joshua', 'John Wood', '{"tense"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Shall we play a game?' and movie_title = 'WarGames'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Whoever saves one life, saves the world entire.', 'Schindler''s List', 1993, 'Itzhak Stern', 'Ben Kingsley', '{"dramatic","inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Whoever saves one life, saves the world entire.' and movie_title = 'Schindler''s List'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Here at NASA we all pee the same color.', 'Hidden Figures', 2016, 'Al Harrison', 'Kevin Costner', '{"dramatic","funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Here at NASA we all pee the same color.' and movie_title = 'Hidden Figures'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Now you''re in the Sunken Place.', 'Get Out', 2017, 'Missy Armitage', 'Catherine Keener', '{"eerie","threatening"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Now you''re in the Sunken Place.' and movie_title = 'Get Out'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'You know what kind of plan never fails? No plan at all.', 'Parasite', 2019, 'Ki-taek', 'Song Kang-ho', '{"dark","witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'You know what kind of plan never fails? No plan at all.' and movie_title = 'Parasite'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Fear is the mind-killer.', 'Dune', 2021, 'Lady Jessica', 'Rebecca Ferguson', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Fear is the mind-killer.' and movie_title = 'Dune'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Do you guys ever think about dying?', 'Barbie', 2023, 'Barbie', 'Margot Robbie', '{"funny","dark"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Do you guys ever think about dying?' and movie_title = 'Barbie'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Now I am become Death, the destroyer of worlds.', 'Oppenheimer', 2023, 'J. Robert Oppenheimer', 'Cillian Murphy', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Now I am become Death, the destroyer of worlds.' and movie_title = 'Oppenheimer'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I''m vengeance.', 'The Batman', 2022, 'Batman', 'Robert Pattinson', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I''m vengeance.' and movie_title = 'The Batman'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Chewie, we''re home.', 'Star Wars: The Force Awakens', 2015, 'Han Solo', 'Harrison Ford', '{"wholesome"}', 'easy'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Chewie, we''re home.' and movie_title = 'Star Wars: The Force Awakens'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Explain this to me like I''m a four-year-old.', 'Philadelphia', 1993, 'Andrew Beckett', 'Tom Hanks', '{"dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Explain this to me like I''m a four-year-old.' and movie_title = 'Philadelphia'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Well, what if there is no tomorrow? There wasn''t one today.', 'Groundhog Day', 1993, 'Phil Connors', 'Bill Murray', '{"funny","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Well, what if there is no tomorrow? There wasn''t one today.' and movie_title = 'Groundhog Day'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I want you to hit me as hard as you can.', 'Fight Club', 1999, 'The Narrator', 'Edward Norton', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I want you to hit me as hard as you can.' and movie_title = 'Fight Club'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'That''ll do, Donkey. That''ll do.', 'Shrek', 2001, 'Shrek', 'Mike Myers', '{"funny","wholesome"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'That''ll do, Donkey. That''ll do.' and movie_title = 'Shrek'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Put that thing back where it came from or so help me!', 'Monsters, Inc.', 2001, 'Mike Wazowski', 'Billy Crystal', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Put that thing back where it came from or so help me!' and movie_title = 'Monsters, Inc.'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I believe there''s a hero in all of us.', 'Spider-Man 2', 2004, 'Aunt May', 'Rosemary Harris', '{"inspirational"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I believe there''s a hero in all of us.' and movie_title = 'Spider-Man 2'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The problems of three little people don''t amount to a hill of beans in this crazy world.', 'Casablanca', 1942, 'Rick Blaine', 'Humphrey Bogart', '{"romantic","dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The problems of three little people don''t amount to a hill of beans in this crazy world.' and movie_title = 'Casablanca'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'The world, Chico. And everything in it.', 'Scarface', 1983, 'Tony Montana', 'Al Pacino', '{"dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'The world, Chico. And everything in it.' and movie_title = 'Scarface'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s not the plane, it''s the pilot.', 'Top Gun: Maverick', 2022, 'Bradley Bradshaw', 'Miles Teller', '{"cool"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s not the plane, it''s the pilot.' and movie_title = 'Top Gun: Maverick'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'In another life, I would have really liked just doing laundry and taxes with you.', 'Everything Everywhere All at Once', 2022, 'Waymond Wang', 'Ke Huy Quan', '{"romantic","dramatic"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'In another life, I would have really liked just doing laundry and taxes with you.' and movie_title = 'Everything Everywhere All at Once'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Take her to the moon for me. Okay?', 'Inside Out', 2015, 'Bing Bong', 'Richard Kind', '{"wholesome","dramatic"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Take her to the moon for me. Okay?' and movie_title = 'Inside Out'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'It''s called a hustle, sweetheart.', 'Zootopia', 2016, 'Nick Wilde', 'Jason Bateman', '{"witty"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'It''s called a hustle, sweetheart.' and movie_title = 'Zootopia'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'I suspect foul play.', 'Knives Out', 2019, 'Benoit Blanc', 'Daniel Craig', '{"witty"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'I suspect foul play.' and movie_title = 'Knives Out'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Don''t cry in front of the Mexicans.', 'Once Upon a Time in Hollywood', 2019, 'Cliff Booth', 'Brad Pitt', '{"funny"}', 'hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Don''t cry in front of the Mexicans.' and movie_title = 'Once Upon a Time in Hollywood'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'A strange game. The only winning move is not to play.', 'WarGames', 1983, 'Joshua', 'John Wood', '{"dramatic"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'A strange game. The only winning move is not to play.' and movie_title = 'WarGames'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Wouldn''t you prefer a good game of chess?', 'WarGames', 1983, 'Joshua', 'John Wood', '{"tense"}', 'extra_hard'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Wouldn''t you prefer a good game of chess?' and movie_title = 'WarGames'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Spit spot!', 'Mary Poppins', 1964, 'Mary Poppins', 'Julie Andrews', '{"wholesome","funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Spit spot!' and movie_title = 'Mary Poppins'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Practically perfect in every way.', 'Mary Poppins', 1964, 'Mary Poppins', 'Julie Andrews', '{"wholesome","funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Practically perfect in every way.' and movie_title = 'Mary Poppins'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'In Italy for thirty years under the Borgias they had warfare, terror, murder, and bloodshed, but they produced Michelangelo, Leonardo da Vinci, and the Renaissance.', 'The Third Man', 1949, 'Harry Lime', 'Orson Welles', '{"witty"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'In Italy for thirty years under the Borgias they had warfare, terror, murder, and bloodshed, but they produced Michelangelo, Leonardo da Vinci, and the Renaissance.' and movie_title = 'The Third Man'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'In Switzerland they had brotherly love, they had five hundred years of democracy and peace, and what did that produce? The cuckoo clock.', 'The Third Man', 1949, 'Harry Lime', 'Orson Welles', '{"witty"}', 'genius'
where not exists (
  select 1 from public.quotes
  where quote_text = 'In Switzerland they had brotherly love, they had five hundred years of democracy and peace, and what did that produce? The cuckoo clock.' and movie_title = 'The Third Man'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'No wire hangers!', 'Mommie Dearest', 1981, 'Joan Crawford', 'Faye Dunaway', '{"angry"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'No wire hangers!' and movie_title = 'Mommie Dearest'
);

insert into public.quotes (quote_text, movie_title, year, "character", actor, tone_tags, difficulty_hint)
select 'Help me help you.', 'Jerry Maguire', 1996, 'Jerry Maguire', 'Tom Cruise', '{"funny"}', 'medium'
where not exists (
  select 1 from public.quotes
  where quote_text = 'Help me help you.' and movie_title = 'Jerry Maguire'
);
