-- Vinyl collective: test data
-- Run in pgAdmin right AFTER schema.sql (schema.sql empties the tables, so the ids below start at 1).
-- Track lengths are approximate. Borrowers are fictional people.

-- Countries
INSERT INTO country (name) VALUES
  ('United Kingdom'),
  ('United States'),
  ('Denmark'),
  ('Sweden'),
  ('Norway'),
  ('Iceland'),
  ('Ireland'),
  ('Canada'),
  ('Australia'),
  ('France'),
  ('Germany'),
  ('Jamaica'),
  ('Brazil'),
  ('Netherlands');

-- Genres
INSERT INTO genre (name) VALUES
  ('Rock'),
  ('Pop'),
  ('Jazz'),
  ('Soul'),
  ('Hip-hop'),
  ('Electronic'),
  ('Indie'),
  ('Folk'),
  ('Punk'),
  ('R&B'),
  ('Reggae'),
  ('Alternative'),
  ('Metal'),
  ('Funk'),
  ('Singer-songwriter'),
  ('Trip-hop'),
  ('Dansk');

-- Artists: (name, country_id, formed_year)
INSERT INTO artist (name, country_id, formed_year) VALUES
  ('The Beatles', 1, 1960),  -- id 1, United Kingdom
  ('Fleetwood Mac', 1, 1967),  -- id 2, United Kingdom
  ('Beyoncé', 2, 1997),  -- id 3, United States
  ('Kendrick Lamar', 2, 2003),  -- id 4, United States
  ('Miles Davis', 2, 1944),  -- id 5, United States
  ('Pink Floyd', 1, 1965),  -- id 6, United Kingdom
  ('Radiohead', 1, 1985),  -- id 7, United Kingdom
  ('Nirvana', 2, 1987),  -- id 8, United States
  ('Michael Jackson', 2, 1964),  -- id 9, United States
  ('Amy Winehouse', 1, 2002),  -- id 10, United Kingdom
  ('Daft Punk', 10, 1993),  -- id 11, France
  ('AC/DC', 9, 1973),  -- id 12, Australia
  ('The Strokes', 2, 1998),  -- id 13, United States
  ('Portishead', 1, 1991),  -- id 14, United Kingdom
  ('Joni Mitchell', 8, 1964),  -- id 15, Canada
  ('Adele', 1, 2006),  -- id 16, United Kingdom
  ('Marvin Gaye', 2, 1961),  -- id 17, United States
  ('Prince', 2, 1975),  -- id 18, United States
  ('Joy Division', 1, 1976),  -- id 19, United Kingdom
  ('ABBA', 4, 1972),  -- id 20, Sweden
  ('John Coltrane', 2, 1945),  -- id 21, United States
  ('Bob Marley & The Wailers', 12, 1963),  -- id 22, Jamaica
  ('David Bowie', 1, 1962),  -- id 23, United Kingdom
  ('Led Zeppelin', 1, 1968),  -- id 24, United Kingdom
  ('The Rolling Stones', 1, 1962),  -- id 25, United Kingdom
  ('Stevie Wonder', 2, 1961),  -- id 26, United States
  ('Björk', 6, 1977),  -- id 27, Iceland
  ('Sigur Rós', 6, 1994),  -- id 28, Iceland
  ('Robyn', 4, 1993),  -- id 29, Sweden
  ('Gasolin''', 3, 1969),  -- id 30, Denmark
  ('Kim Larsen', 3, 1969),  -- id 31, Denmark
  ('Mew', 3, 1994),  -- id 32, Denmark
  ('Aqua', 3, 1989),  -- id 33, Denmark
  ('Volbeat', 3, 2001),  -- id 34, Denmark
  ('Lukas Graham', 3, 2011),  -- id 35, Denmark
  ('a-ha', 5, 1982),  -- id 36, Norway
  ('Arctic Monkeys', 1, 2002),  -- id 37, United Kingdom
  ('Arcade Fire', 8, 2001),  -- id 38, Canada
  ('Frank Ocean', 2, 2005),  -- id 39, United States
  ('Lauryn Hill', 2, 1993),  -- id 40, United States
  ('Tame Impala', 9, 2007),  -- id 41, Australia
  ('U2', 7, 1976),  -- id 42, Ireland
  ('Kraftwerk', 11, 1970),  -- id 43, Germany
  ('Os Mutantes', 13, 1966),  -- id 44, Brazil
  ('Bruce Springsteen', 2, 1972),  -- id 45, United States
  ('The Velvet Underground', 2, 1964),  -- id 46, United States
  ('Queen', 1, 1970),  -- id 47, United Kingdom
  ('The Clash', 1, 1976),  -- id 48, United Kingdom
  ('Talking Heads', 2, 1975),  -- id 49, United States
  ('Kate Bush', 1, 1975),  -- id 50, United Kingdom
  ('Massive Attack', 1, 1988),  -- id 51, United Kingdom
  ('Taylor Swift', 2, 2004),  -- id 52, United States
  ('Billie Eilish', 2, 2015),  -- id 53, United States
  ('Lana Del Rey', 2, 2005),  -- id 54, United States
  ('Bon Iver', 2, 2006),  -- id 55, United States
  ('Fleet Foxes', 2, 2006),  -- id 56, United States
  ('The Cure', 1, 1978),  -- id 57, United Kingdom
  ('Depeche Mode', 1, 1980),  -- id 58, United Kingdom
  ('Oasis', 1, 1991),  -- id 59, United Kingdom
  ('Blur', 1, 1988),  -- id 60, United Kingdom
  ('Dua Lipa', 1, 2015),  -- id 61, United Kingdom
  ('Nina Simone', 2, 1954);  -- id 62, United States

-- Record labels: (name, country_id)
INSERT INTO label (name, country_id) VALUES
  ('Apple Records', 1),  -- id 1
  ('Parlophone', 1),  -- id 2
  ('Warner Bros.', 2),  -- id 3
  ('Parkwood Entertainment', 2),  -- id 4
  ('Top Dawg Entertainment', 2),  -- id 5
  ('Columbia', 2),  -- id 6
  ('Harvest', 1),  -- id 7
  ('XL Recordings', 1),  -- id 8
  ('DGC', 2),  -- id 9
  ('Epic', 2),  -- id 10
  ('Island', 1),  -- id 11
  ('Virgin', 1),  -- id 12
  ('Atlantic', 2),  -- id 13
  ('Rough Trade', 1),  -- id 14
  ('Go! Beat', 1),  -- id 15
  ('Reprise', 2),  -- id 16
  ('Tamla', 2),  -- id 17
  ('Factory', 1),  -- id 18
  ('Polar Music', 4),  -- id 19
  ('Impulse!', 2),  -- id 20
  ('RCA', 2),  -- id 21
  ('Rolling Stones Records', 1),  -- id 22
  ('One Little Indian', 1),  -- id 23
  ('Smekkleysa', 6),  -- id 24
  ('Konichiwa Records', 4),  -- id 25
  ('CBS', 2),  -- id 26
  ('Polydor', 2),  -- id 27
  ('Universal Music', 2),  -- id 28
  ('Mascot Records', 14),  -- id 29
  ('Copenhagen Records', 3),  -- id 30
  ('Domino', 1),  -- id 31
  ('Merge Records', 2),  -- id 32
  ('Def Jam', 2),  -- id 33
  ('Modular Recordings', 2),  -- id 34
  ('Kling Klang', 11),  -- id 35
  ('Verve', 2),  -- id 36
  ('EMI', 1),  -- id 37
  ('Sire', 2),  -- id 38
  ('Big Machine', 2),  -- id 39
  ('Interscope', 2),  -- id 40
  ('Jagjaguwar', 2),  -- id 41
  ('Sub Pop', 2),  -- id 42
  ('Fiction', 1),  -- id 43
  ('Mute', 1),  -- id 44
  ('Creation', 1),  -- id 45
  ('Food', 1),  -- id 46
  ('Warner', 2),  -- id 47
  ('Philips', 2);  -- id 48

-- Albums: (title, release_year, artist_id, label_id)
INSERT INTO album (title, release_year, artist_id, label_id) VALUES
  ('Abbey Road', 1969, 1, 1),  -- id 1, The Beatles
  ('Revolver', 1966, 1, 2),  -- id 2, The Beatles
  ('Rumours', 1977, 2, 3),  -- id 3, Fleetwood Mac
  ('Lemonade', 2016, 3, 4),  -- id 4, Beyoncé
  ('To Pimp a Butterfly', 2015, 4, 5),  -- id 5, Kendrick Lamar
  ('Kind of Blue', 1959, 5, 6),  -- id 6, Miles Davis
  ('The Dark Side of the Moon', 1973, 6, 7),  -- id 7, Pink Floyd
  ('Wish You Were Here', 1975, 6, 7),  -- id 8, Pink Floyd
  ('OK Computer', 1997, 7, 2),  -- id 9, Radiohead
  ('In Rainbows', 2007, 7, 8),  -- id 10, Radiohead
  ('Nevermind', 1991, 8, 9),  -- id 11, Nirvana
  ('Thriller', 1982, 9, 10),  -- id 12, Michael Jackson
  ('Back to Black', 2006, 10, 11),  -- id 13, Amy Winehouse
  ('Discovery', 2001, 11, 12),  -- id 14, Daft Punk
  ('Random Access Memories', 2013, 11, 6),  -- id 15, Daft Punk
  ('Back in Black', 1980, 12, 13),  -- id 16, AC/DC
  ('Is This It', 2001, 13, 14),  -- id 17, The Strokes
  ('Dummy', 1994, 14, 15),  -- id 18, Portishead
  ('Blue', 1971, 15, 16),  -- id 19, Joni Mitchell
  ('21', 2011, 16, 8),  -- id 20, Adele
  ('What''s Going On', 1971, 17, 17),  -- id 21, Marvin Gaye
  ('Purple Rain', 1984, 18, 3),  -- id 22, Prince
  ('Unknown Pleasures', 1979, 19, 18),  -- id 23, Joy Division
  ('Arrival', 1976, 20, 19),  -- id 24, ABBA
  ('A Love Supreme', 1965, 21, 20),  -- id 25, John Coltrane
  ('Exodus', 1977, 22, 11),  -- id 26, Bob Marley & The Wailers
  ('The Rise and Fall of Ziggy Stardust and the Spiders from Mars', 1972, 23, 21),  -- id 27, David Bowie
  ('Led Zeppelin IV', 1971, 24, 13),  -- id 28, Led Zeppelin
  ('Sticky Fingers', 1971, 25, 22),  -- id 29, The Rolling Stones
  ('Songs in the Key of Life', 1976, 26, 17),  -- id 30, Stevie Wonder
  ('Homogenic', 1997, 27, 23),  -- id 31, Björk
  ('Ágætis byrjun', 1999, 28, 24),  -- id 32, Sigur Rós
  ('Body Talk', 2010, 29, 25),  -- id 33, Robyn
  ('Gasolin'' 3', 1971, 30, 26),  -- id 34, Gasolin'
  ('Værsgo', 1973, 31, 27),  -- id 35, Kim Larsen
  ('Frengers', 2003, 32, 10),  -- id 36, Mew
  ('Aquarium', 1997, 33, 28),  -- id 37, Aqua
  ('Guitar Gangsters & Cadillac Blood', 2008, 34, 29),  -- id 38, Volbeat
  ('Lukas Graham', 2015, 35, 30),  -- id 39, Lukas Graham
  ('Hunting High and Low', 1985, 36, 3),  -- id 40, a-ha
  ('AM', 2013, 37, 31),  -- id 41, Arctic Monkeys
  ('Whatever People Say I Am, That''s What I''m Not', 2006, 37, 31),  -- id 42, Arctic Monkeys
  ('Funeral', 2004, 38, 32),  -- id 43, Arcade Fire
  ('Channel Orange', 2012, 39, 33),  -- id 44, Frank Ocean
  ('The Miseducation of Lauryn Hill', 1998, 40, 6),  -- id 45, Lauryn Hill
  ('Lonerism', 2012, 41, 34),  -- id 46, Tame Impala
  ('The Joshua Tree', 1987, 42, 11),  -- id 47, U2
  ('Trans-Europe Express', 1977, 43, 35),  -- id 48, Kraftwerk
  ('Os Mutantes', 1968, 44, 27),  -- id 49, Os Mutantes
  ('Born to Run', 1975, 45, 6),  -- id 50, Bruce Springsteen
  ('The Velvet Underground & Nico', 1967, 46, 36),  -- id 51, The Velvet Underground
  ('A Night at the Opera', 1975, 47, 37),  -- id 52, Queen
  ('London Calling', 1979, 48, 26),  -- id 53, The Clash
  ('Remain in Light', 1980, 49, 38),  -- id 54, Talking Heads
  ('Hounds of Love', 1985, 50, 37),  -- id 55, Kate Bush
  ('Mezzanine', 1998, 51, 12),  -- id 56, Massive Attack
  ('1989', 2014, 52, 39),  -- id 57, Taylor Swift
  ('When We All Fall Asleep, Where Do We Go?', 2019, 53, 40),  -- id 58, Billie Eilish
  ('Born to Die', 2012, 54, 40),  -- id 59, Lana Del Rey
  ('For Emma, Forever Ago', 2007, 55, 41),  -- id 60, Bon Iver
  ('Fleet Foxes', 2008, 56, 42),  -- id 61, Fleet Foxes
  ('Disintegration', 1989, 57, 43),  -- id 62, The Cure
  ('Violator', 1990, 58, 44),  -- id 63, Depeche Mode
  ('(What''s the Story) Morning Glory?', 1995, 59, 45),  -- id 64, Oasis
  ('Parklife', 1994, 60, 46),  -- id 65, Blur
  ('Future Nostalgia', 2020, 61, 47),  -- id 66, Dua Lipa
  ('Wild Is the Wind', 1966, 62, 48);  -- id 67, Nina Simone

-- Which genres each album has (many-to-many): (album_id, genre_id)
INSERT INTO album_genre (album_id, genre_id) VALUES
  (1, 1),  -- Abbey Road: Rock
  (1, 2),  -- Abbey Road: Pop
  (2, 1),  -- Revolver: Rock
  (2, 2),  -- Revolver: Pop
  (3, 1),  -- Rumours: Rock
  (3, 2),  -- Rumours: Pop
  (4, 10),  -- Lemonade: R&B
  (4, 2),  -- Lemonade: Pop
  (5, 5),  -- To Pimp a Butterfly: Hip-hop
  (5, 14),  -- To Pimp a Butterfly: Funk
  (6, 3),  -- Kind of Blue: Jazz
  (7, 1),  -- The Dark Side of the Moon: Rock
  (8, 1),  -- Wish You Were Here: Rock
  (9, 12),  -- OK Computer: Alternative
  (9, 1),  -- OK Computer: Rock
  (10, 12),  -- In Rainbows: Alternative
  (11, 12),  -- Nevermind: Alternative
  (11, 1),  -- Nevermind: Rock
  (12, 2),  -- Thriller: Pop
  (12, 10),  -- Thriller: R&B
  (13, 4),  -- Back to Black: Soul
  (13, 10),  -- Back to Black: R&B
  (14, 6),  -- Discovery: Electronic
  (15, 6),  -- Random Access Memories: Electronic
  (15, 14),  -- Random Access Memories: Funk
  (16, 1),  -- Back in Black: Rock
  (16, 13),  -- Back in Black: Metal
  (17, 7),  -- Is This It: Indie
  (17, 1),  -- Is This It: Rock
  (18, 16),  -- Dummy: Trip-hop
  (18, 6),  -- Dummy: Electronic
  (19, 8),  -- Blue: Folk
  (19, 15),  -- Blue: Singer-songwriter
  (20, 2),  -- 21: Pop
  (20, 4),  -- 21: Soul
  (21, 4),  -- What's Going On: Soul
  (22, 2),  -- Purple Rain: Pop
  (22, 14),  -- Purple Rain: Funk
  (23, 9),  -- Unknown Pleasures: Punk
  (23, 12),  -- Unknown Pleasures: Alternative
  (24, 2),  -- Arrival: Pop
  (25, 3),  -- A Love Supreme: Jazz
  (26, 11),  -- Exodus: Reggae
  (27, 1),  -- The Rise and Fall of Ziggy Stardust and the Spiders from Mars: Rock
  (28, 1),  -- Led Zeppelin IV: Rock
  (28, 13),  -- Led Zeppelin IV: Metal
  (29, 1),  -- Sticky Fingers: Rock
  (30, 4),  -- Songs in the Key of Life: Soul
  (30, 14),  -- Songs in the Key of Life: Funk
  (31, 6),  -- Homogenic: Electronic
  (31, 12),  -- Homogenic: Alternative
  (32, 12),  -- Ágætis byrjun: Alternative
  (33, 2),  -- Body Talk: Pop
  (33, 6),  -- Body Talk: Electronic
  (34, 1),  -- Gasolin' 3: Rock
  (34, 17),  -- Gasolin' 3: Dansk
  (35, 1),  -- Værsgo: Rock
  (35, 17),  -- Værsgo: Dansk
  (36, 12),  -- Frengers: Alternative
  (36, 17),  -- Frengers: Dansk
  (37, 2),  -- Aquarium: Pop
  (37, 17),  -- Aquarium: Dansk
  (38, 13),  -- Guitar Gangsters & Cadillac Blood: Metal
  (38, 17),  -- Guitar Gangsters & Cadillac Blood: Dansk
  (39, 2),  -- Lukas Graham: Pop
  (39, 17),  -- Lukas Graham: Dansk
  (40, 2),  -- Hunting High and Low: Pop
  (41, 7),  -- AM: Indie
  (41, 1),  -- AM: Rock
  (42, 7),  -- Whatever People Say I Am, That's What I'm Not: Indie
  (42, 1),  -- Whatever People Say I Am, That's What I'm Not: Rock
  (43, 7),  -- Funeral: Indie
  (44, 10),  -- Channel Orange: R&B
  (45, 5),  -- The Miseducation of Lauryn Hill: Hip-hop
  (45, 4),  -- The Miseducation of Lauryn Hill: Soul
  (46, 12),  -- Lonerism: Alternative
  (46, 1),  -- Lonerism: Rock
  (47, 1),  -- The Joshua Tree: Rock
  (48, 6),  -- Trans-Europe Express: Electronic
  (49, 1),  -- Os Mutantes: Rock
  (50, 1),  -- Born to Run: Rock
  (51, 1),  -- The Velvet Underground & Nico: Rock
  (51, 12),  -- The Velvet Underground & Nico: Alternative
  (52, 1),  -- A Night at the Opera: Rock
  (53, 9),  -- London Calling: Punk
  (53, 1),  -- London Calling: Rock
  (54, 12),  -- Remain in Light: Alternative
  (54, 14),  -- Remain in Light: Funk
  (55, 2),  -- Hounds of Love: Pop
  (55, 12),  -- Hounds of Love: Alternative
  (56, 16),  -- Mezzanine: Trip-hop
  (56, 6),  -- Mezzanine: Electronic
  (57, 2),  -- 1989: Pop
  (58, 2),  -- When We All Fall Asleep, Where Do We Go?: Pop
  (58, 12),  -- When We All Fall Asleep, Where Do We Go?: Alternative
  (59, 2),  -- Born to Die: Pop
  (59, 12),  -- Born to Die: Alternative
  (60, 8),  -- For Emma, Forever Ago: Folk
  (60, 7),  -- For Emma, Forever Ago: Indie
  (61, 8),  -- Fleet Foxes: Folk
  (61, 7),  -- Fleet Foxes: Indie
  (62, 12),  -- Disintegration: Alternative
  (63, 6),  -- Violator: Electronic
  (63, 12),  -- Violator: Alternative
  (64, 1),  -- (What's the Story) Morning Glory?: Rock
  (64, 7),  -- (What's the Story) Morning Glory?: Indie
  (65, 7),  -- Parklife: Indie
  (65, 2),  -- Parklife: Pop
  (66, 2),  -- Future Nostalgia: Pop
  (67, 3),  -- Wild Is the Wind: Jazz
  (67, 4);  -- Wild Is the Wind: Soul

-- Tracks: (album_id, title, track_number, duration_sec)
INSERT INTO track (album_id, title, track_number, duration_sec) VALUES
  (1, 'Come Together', 1, 260),
  (1, 'Something', 2, 183),
  (1, 'Maxwell''s Silver Hammer', 3, 207),
  (1, 'Oh! Darling', 4, 206),
  (1, 'Octopus''s Garden', 5, 171),
  (1, 'I Want You (She''s So Heavy)', 6, 467),
  (1, 'Here Comes the Sun', 7, 185),
  (1, 'Because', 8, 165),
  (1, 'You Never Give Me Your Money', 9, 242),
  (1, 'Sun King', 10, 146),
  (1, 'Mean Mr. Mustard', 11, 66),
  (1, 'Polythene Pam', 12, 72),
  (1, 'She Came In Through the Bathroom Window', 13, 117),
  (1, 'Golden Slumbers', 14, 91),
  (1, 'Carry That Weight', 15, 96),
  (1, 'The End', 16, 139),
  (1, 'Her Majesty', 17, 23),
  (3, 'Second Hand News', 1, 163),
  (3, 'Dreams', 2, 254),
  (3, 'Never Going Back Again', 3, 122),
  (3, 'Don''t Stop', 4, 191),
  (3, 'Go Your Own Way', 5, 218),
  (3, 'Songbird', 6, 200),
  (3, 'The Chain', 7, 268),
  (3, 'You Make Loving Fun', 8, 211),
  (3, 'I Don''t Want to Know', 9, 191),
  (3, 'Oh Daddy', 10, 234),
  (3, 'Gold Dust Woman', 11, 291),
  (4, 'Pray You Catch Me', 1, 196),
  (4, 'Hold Up', 2, 221),
  (4, 'Don''t Hurt Yourself', 3, 234),
  (4, 'Sorry', 4, 233),
  (4, '6 Inch', 5, 260),
  (4, 'Daddy Lessons', 6, 288),
  (4, 'Love Drought', 7, 237),
  (4, 'Sandcastles', 8, 183),
  (4, 'Forward', 9, 79),
  (4, 'Freedom', 10, 289),
  (4, 'All Night', 11, 322),
  (4, 'Formation', 12, 206),
  (5, 'Wesley''s Theory', 1, 287),
  (5, 'For Free? (Interlude)', 2, 130),
  (5, 'King Kunta', 3, 234),
  (5, 'Institutionalized', 4, 271),
  (5, 'These Walls', 5, 300),
  (5, 'u', 6, 268),
  (5, 'Alright', 7, 219),
  (5, 'For Sale? (Interlude)', 8, 291),
  (5, 'Momma', 9, 283),
  (5, 'Hood Politics', 10, 292),
  (5, 'How Much a Dollar Cost', 11, 261),
  (5, 'Complexion (A Zulu Love)', 12, 263),
  (5, 'The Blacker the Berry', 13, 328),
  (5, 'You Ain''t Gotta Lie (Momma Said)', 14, 241),
  (5, 'i', 15, 336),
  (5, 'Mortal Man', 16, 727),
  (6, 'So What', 1, 562),
  (6, 'Freddie Freeloader', 2, 586),
  (6, 'Blue in Green', 3, 337),
  (6, 'All Blues', 4, 693),
  (6, 'Flamenco Sketches', 5, 566),
  (7, 'Speak to Me', 1, 73),
  (7, 'Breathe', 2, 163),
  (7, 'On the Run', 3, 216),
  (7, 'Time', 4, 413),
  (7, 'The Great Gig in the Sky', 5, 276),
  (7, 'Money', 6, 383),
  (7, 'Us and Them', 7, 469),
  (7, 'Any Colour You Like', 8, 206),
  (7, 'Brain Damage', 9, 229),
  (7, 'Eclipse', 10, 123),
  (9, 'Airbag', 1, 284),
  (9, 'Paranoid Android', 2, 383),
  (9, 'Subterranean Homesick Alien', 3, 267),
  (9, 'Exit Music (For a Film)', 4, 264),
  (9, 'Let Down', 5, 299),
  (9, 'Karma Police', 6, 261),
  (9, 'Fitter Happier', 7, 117),
  (9, 'Electioneering', 8, 230),
  (9, 'Climbing Up the Walls', 9, 285),
  (9, 'No Surprises', 10, 228),
  (9, 'Lucky', 11, 259),
  (9, 'The Tourist', 12, 324),
  (11, 'Smells Like Teen Spirit', 1, 301),
  (11, 'In Bloom', 2, 254),
  (11, 'Come as You Are', 3, 218),
  (11, 'Breed', 4, 183),
  (11, 'Lithium', 5, 257),
  (11, 'Polly', 6, 177),
  (11, 'Territorial Pissings', 7, 142),
  (11, 'Drain You', 8, 223),
  (11, 'Lounge Act', 9, 156),
  (11, 'Stay Away', 10, 212),
  (11, 'On a Plain', 11, 196),
  (11, 'Something in the Way', 12, 232),
  (12, 'Wanna Be Startin'' Somethin''', 1, 363),
  (12, 'Baby Be Mine', 2, 260),
  (12, 'The Girl Is Mine', 3, 222),
  (12, 'Thriller', 4, 357),
  (12, 'Beat It', 5, 258),
  (12, 'Billie Jean', 6, 294),
  (12, 'Human Nature', 7, 246),
  (12, 'P.Y.T. (Pretty Young Thing)', 8, 239),
  (12, 'The Lady in My Life', 9, 300),
  (13, 'Rehab', 1, 214),
  (13, 'You Know I''m No Good', 2, 257),
  (13, 'Me & Mr Jones', 3, 153),
  (13, 'Just Friends', 4, 193),
  (13, 'Back to Black', 5, 241),
  (13, 'Love Is a Losing Game', 6, 155),
  (13, 'Tears Dry on Their Own', 7, 186),
  (13, 'Wake Up Alone', 8, 222),
  (13, 'Some Unholy War', 9, 142),
  (13, 'He Can Only Hold Her', 10, 166),
  (13, 'Addicted', 11, 165),
  (14, 'One More Time', 1, 320),
  (14, 'Aerodynamic', 2, 207),
  (14, 'Digital Love', 3, 298),
  (14, 'Harder, Better, Faster, Stronger', 4, 224),
  (14, 'Crescendolls', 5, 211),
  (14, 'Nightvision', 6, 104),
  (14, 'Superheroes', 7, 237),
  (14, 'High Life', 8, 201),
  (14, 'Something About Us', 9, 231),
  (14, 'Voyager', 10, 227),
  (14, 'Veridis Quo', 11, 344),
  (14, 'Short Circuit', 12, 206),
  (14, 'Face to Face', 13, 238),
  (14, 'Too Long', 14, 600),
  (16, 'Hells Bells', 1, 312),
  (16, 'Shoot to Thrill', 2, 317),
  (16, 'What Do You Do for Money Honey', 3, 215),
  (16, 'Given the Dog a Bone', 4, 212),
  (16, 'Let Me Put My Love Into You', 5, 255),
  (16, 'Back in Black', 6, 255),
  (16, 'You Shook Me All Night Long', 7, 210),
  (16, 'Have a Drink on Me', 8, 238),
  (16, 'Shake a Leg', 9, 246),
  (16, 'Rock and Roll Ain''t Noise Pollution', 10, 255),
  (17, 'Is This It', 1, 155),
  (17, 'The Modern Age', 2, 212),
  (17, 'Soma', 3, 157),
  (17, 'Barely Legal', 4, 238),
  (17, 'Someday', 5, 187),
  (17, 'Alone, Together', 6, 192),
  (17, 'Last Nite', 7, 193),
  (17, 'Hard to Explain', 8, 227),
  (17, 'New York City Cops', 9, 216),
  (17, 'Trying Your Luck', 10, 207),
  (17, 'Take It or Leave It', 11, 196),
  (18, 'Mysterons', 1, 302),
  (18, 'Sour Times', 2, 251),
  (18, 'Strangers', 3, 238),
  (18, 'It Could Be Sweet', 4, 256),
  (18, 'Wandering Star', 5, 291),
  (18, 'It''s a Fire', 6, 229),
  (18, 'Numb', 7, 234),
  (18, 'Roads', 8, 305),
  (18, 'Pedestal', 9, 219),
  (18, 'Biscuit', 10, 301),
  (18, 'Glory Box', 11, 306),
  (19, 'All I Want', 1, 212),
  (19, 'My Old Man', 2, 213),
  (19, 'Little Green', 3, 205),
  (19, 'Carey', 4, 180),
  (19, 'Blue', 5, 180),
  (19, 'California', 6, 228),
  (19, 'This Flight Tonight', 7, 170),
  (19, 'River', 8, 240),
  (19, 'A Case of You', 9, 260),
  (19, 'The Last Time I Saw Richard', 10, 253),
  (20, 'Rolling in the Deep', 1, 228),
  (20, 'Rumour Has It', 2, 223),
  (20, 'Turning Tables', 3, 250),
  (20, 'Don''t You Remember', 4, 243),
  (20, 'Set Fire to the Rain', 5, 241),
  (20, 'He Won''t Go', 6, 277),
  (20, 'Take It All', 7, 228),
  (20, 'I''ll Be Waiting', 8, 241),
  (20, 'One and Only', 9, 348),
  (20, 'Lovesong', 10, 316),
  (20, 'Someone Like You', 11, 285),
  (21, 'What''s Going On', 1, 233),
  (21, 'What''s Happening Brother', 2, 163),
  (21, 'Flyin'' High (In the Friendly Sky)', 3, 229),
  (21, 'Save the Children', 4, 243),
  (21, 'God Is Love', 5, 101),
  (21, 'Mercy Mercy Me (The Ecology)', 6, 194),
  (21, 'Right On', 7, 451),
  (21, 'Wholy Holy', 8, 188),
  (21, 'Inner City Blues (Make Me Wanna Holler)', 9, 326),
  (22, 'Let''s Go Crazy', 1, 279),
  (22, 'Take Me with U', 2, 234),
  (22, 'The Beautiful Ones', 3, 313),
  (22, 'Computer Blue', 4, 239),
  (22, 'Darling Nikki', 5, 254),
  (22, 'When Doves Cry', 6, 354),
  (22, 'I Would Die 4 U', 7, 169),
  (22, 'Baby I''m a Star', 8, 264),
  (22, 'Purple Rain', 9, 521),
  (23, 'Disorder', 1, 209),
  (23, 'Day of the Lords', 2, 288),
  (23, 'Candidate', 3, 185),
  (23, 'Insight', 4, 269),
  (23, 'New Dawn Fades', 5, 287),
  (23, 'She''s Lost Control', 6, 237),
  (23, 'Shadowplay', 7, 233),
  (23, 'Wilderness', 8, 158),
  (23, 'Interzone', 9, 136),
  (23, 'I Remember Nothing', 10, 353),
  (24, 'When I Kissed the Teacher', 1, 180),
  (24, 'Dancing Queen', 2, 230),
  (24, 'My Love, My Life', 3, 232),
  (24, 'Dum Dum Diddle', 4, 173),
  (24, 'Knowing Me, Knowing You', 5, 241),
  (24, 'Money, Money, Money', 6, 185),
  (24, 'That''s Me', 7, 196),
  (24, 'Why Did It Have to Be Me?', 8, 200),
  (24, 'Tiger', 9, 175),
  (24, 'Arrival', 10, 180);

-- Physical copies: (album_id, format, condition, purchase_price, purchase_date, shelf_location)
INSERT INTO album_copy (album_id, format, condition, purchase_price, purchase_date, shelf_location) VALUES
  (1, 'vinyl', 'God', 150.00, '2024-01-19', 'Reol B-2'),  -- copy id 1, Abbey Road
  (2, 'vinyl', 'Rimelig', 199.00, '2019-02-23', 'Reol B-1'),  -- copy id 2, Revolver
  (2, 'cd', 'Meget god', 60.00, '2020-01-28', 'Reol B-1'),  -- copy id 3, Revolver
  (3, 'vinyl', 'God', 349.00, '2022-05-22', 'Reol F-2'),  -- copy id 4, Rumours
  (3, 'cd', 'God', 99.00, '2021-10-19', 'Reol F-2'),  -- copy id 5, Rumours
  (4, 'vinyl', 'Mint', 299.00, '2025-04-04', 'Reol B-4'),  -- copy id 6, Lemonade
  (4, 'cd', 'Rimelig', 75.00, '2025-07-15', 'Reol B-1'),  -- copy id 7, Lemonade
  (5, 'vinyl', 'Meget god', 150.00, '2019-07-24', 'Reol K-1'),  -- copy id 8, To Pimp a Butterfly
  (5, 'cd', 'God', 60.00, '2022-04-18', 'Reol K-2'),  -- copy id 9, To Pimp a Butterfly
  (6, 'vinyl', 'Meget god', 279.00, '2021-05-15', 'Reol M-1'),  -- copy id 10, Kind of Blue
  (7, 'vinyl', 'God', 299.00, '2020-01-21', 'Reol P-1'),  -- copy id 11, The Dark Side of the Moon
  (8, 'vinyl', 'God', 150.00, '2022-03-14', 'Reol P-4'),  -- copy id 12, Wish You Were Here
  (8, 'cd', 'God', 60.00, '2025-01-06', 'Reol P-1'),  -- copy id 13, Wish You Were Here
  (9, 'vinyl', 'God', 279.00, '2023-08-10', 'Reol R-4'),  -- copy id 14, OK Computer
  (10, 'vinyl', 'Mint', 179.00, '2022-05-07', 'Reol R-1'),  -- copy id 15, In Rainbows
  (11, 'vinyl', 'God', 249.00, '2019-01-19', 'Reol N-2'),  -- copy id 16, Nevermind
  (11, 'cd', 'God', 40.00, '2020-03-03', 'Reol N-1'),  -- copy id 17, Nevermind
  (12, 'vinyl', 'Meget god', 199.00, '2025-02-19', 'Reol M-1'),  -- copy id 18, Thriller
  (12, 'cd', 'God', 99.00, '2020-07-22', 'Reol M-3'),  -- copy id 19, Thriller
  (13, 'vinyl', 'Meget god', 229.00, '2022-11-23', 'Reol A-2'),  -- copy id 20, Back to Black
  (14, 'vinyl', 'Rimelig', 229.00, '2025-03-22', 'Reol D-3'),  -- copy id 21, Discovery
  (14, 'cd', 'God', 89.00, '2024-02-01', 'Reol D-1'),  -- copy id 22, Discovery
  (15, 'vinyl', 'Meget god', 150.00, '2022-09-09', 'Reol D-3'),  -- copy id 23, Random Access Memories
  (16, 'vinyl', 'Meget god', 150.00, '2022-06-10', 'Reol A-4'),  -- copy id 24, Back in Black
  (17, 'vinyl', 'Rimelig', 349.00, '2023-10-26', 'Reol S-1'),  -- copy id 25, Is This It
  (17, 'cd', 'Meget god', 99.00, '2023-11-04', 'Reol S-3'),  -- copy id 26, Is This It
  (18, 'vinyl', 'Meget god', 150.00, '2020-09-05', 'Reol P-3'),  -- copy id 27, Dummy
  (19, 'vinyl', 'Rimelig', 199.00, '2024-04-22', 'Reol J-3'),  -- copy id 28, Blue
  (20, 'vinyl', 'Mint', 349.00, '2026-05-28', 'Reol A-1'),  -- copy id 29, 21
  (20, 'cd', 'Meget god', 89.00, '2023-01-01', 'Reol A-2'),  -- copy id 30, 21
  (21, 'vinyl', 'Rimelig', 229.00, '2021-08-18', 'Reol M-4'),  -- copy id 31, What's Going On
  (22, 'vinyl', 'Rimelig', 349.00, '2019-02-03', 'Reol P-2'),  -- copy id 32, Purple Rain
  (23, 'vinyl', 'God', 349.00, '2019-06-19', 'Reol J-2'),  -- copy id 33, Unknown Pleasures
  (23, 'cd', 'Meget god', 89.00, '2021-01-10', 'Reol J-1'),  -- copy id 34, Unknown Pleasures
  (24, 'vinyl', 'Rimelig', 249.00, '2022-11-08', 'Reol A-1'),  -- copy id 35, Arrival
  (25, 'vinyl', 'Meget god', 249.00, '2025-10-24', 'Reol J-2'),  -- copy id 36, A Love Supreme
  (26, 'vinyl', 'Meget god', 179.00, '2021-07-01', 'Reol B-3'),  -- copy id 37, Exodus
  (26, 'cd', 'Rimelig', 89.00, '2022-05-06', 'Reol B-1'),  -- copy id 38, Exodus
  (27, 'vinyl', 'Meget god', 279.00, '2019-08-08', 'Reol D-4'),  -- copy id 39, The Rise and Fall of Ziggy Stardust and the Spiders from Mars
  (28, 'vinyl', 'Mint', 249.00, '2023-04-08', 'Reol L-2'),  -- copy id 40, Led Zeppelin IV
  (29, 'vinyl', 'Mint', 279.00, '2024-05-28', 'Reol R-3'),  -- copy id 41, Sticky Fingers
  (29, 'cd', 'God', 75.00, '2025-11-27', 'Reol R-3'),  -- copy id 42, Sticky Fingers
  (30, 'vinyl', 'God', 120.00, '2020-05-06', 'Reol S-3'),  -- copy id 43, Songs in the Key of Life
  (31, 'vinyl', 'Meget god', 120.00, '2020-10-14', 'Reol B-3'),  -- copy id 44, Homogenic
  (32, 'vinyl', 'Meget god', 279.00, '2020-07-19', 'Reol S-3'),  -- copy id 45, Ágætis byrjun
  (32, 'cd', 'God', 40.00, '2025-01-17', 'Reol S-2'),  -- copy id 46, Ágætis byrjun
  (33, 'vinyl', 'Meget god', 249.00, '2025-02-22', 'Reol R-3'),  -- copy id 47, Body Talk
  (34, 'vinyl', 'Rimelig', 150.00, '2023-09-10', 'Reol G-4'),  -- copy id 48, Gasolin' 3
  (35, 'vinyl', 'Meget god', 249.00, '2025-05-18', 'Reol K-2'),  -- copy id 49, Værsgo
  (35, 'cd', 'Meget god', 89.00, '2025-11-24', 'Reol K-3'),  -- copy id 50, Værsgo
  (36, 'vinyl', 'Meget god', 279.00, '2019-05-10', 'Reol M-4'),  -- copy id 51, Frengers
  (37, 'vinyl', 'Rimelig', 249.00, '2026-08-15', 'Reol A-2'),  -- copy id 52, Aquarium
  (38, 'vinyl', 'Mint', 349.00, '2026-03-22', 'Reol V-3'),  -- copy id 53, Guitar Gangsters & Cadillac Blood
  (38, 'cd', 'Meget god', 99.00, '2024-02-27', 'Reol V-3'),  -- copy id 54, Guitar Gangsters & Cadillac Blood
  (39, 'vinyl', 'Mint', 199.00, '2022-03-01', 'Reol L-2'),  -- copy id 55, Lukas Graham
  (40, 'vinyl', 'Rimelig', 299.00, '2020-08-14', 'Reol A-2'),  -- copy id 56, Hunting High and Low
  (41, 'vinyl', 'Meget god', 279.00, '2026-07-08', 'Reol A-1'),  -- copy id 57, AM
  (41, 'cd', 'Rimelig', 40.00, '2025-04-06', 'Reol A-4'),  -- copy id 58, AM
  (42, 'vinyl', 'Meget god', 120.00, '2022-02-15', 'Reol A-4'),  -- copy id 59, Whatever People Say I Am, That's What I'm Not
  (43, 'vinyl', 'Rimelig', 349.00, '2024-08-20', 'Reol A-4'),  -- copy id 60, Funeral
  (44, 'vinyl', 'God', 349.00, '2026-03-24', 'Reol F-4'),  -- copy id 61, Channel Orange
  (44, 'cd', 'God', 75.00, '2022-11-09', 'Reol F-4'),  -- copy id 62, Channel Orange
  (45, 'vinyl', 'Rimelig', 199.00, '2023-08-03', 'Reol L-3'),  -- copy id 63, The Miseducation of Lauryn Hill
  (46, 'vinyl', 'God', 199.00, '2023-06-11', 'Reol T-1'),  -- copy id 64, Lonerism
  (47, 'vinyl', 'Rimelig', 179.00, '2021-04-13', 'Reol U-2'),  -- copy id 65, The Joshua Tree
  (47, 'cd', 'Meget god', 60.00, '2020-07-14', 'Reol U-4'),  -- copy id 66, The Joshua Tree
  (48, 'vinyl', 'God', 279.00, '2019-04-27', 'Reol K-4'),  -- copy id 67, Trans-Europe Express
  (49, 'vinyl', 'Meget god', 120.00, '2025-08-01', 'Reol O-3'),  -- copy id 68, Os Mutantes
  (50, 'vinyl', 'Rimelig', 279.00, '2025-09-24', 'Reol B-2'),  -- copy id 69, Born to Run
  (50, 'cd', 'God', 89.00, '2022-05-14', 'Reol B-1'),  -- copy id 70, Born to Run
  (51, 'vinyl', 'God', 279.00, '2024-11-22', 'Reol V-2'),  -- copy id 71, The Velvet Underground & Nico
  (52, 'vinyl', 'Mint', 299.00, '2021-10-18', 'Reol Q-4'),  -- copy id 72, A Night at the Opera
  (53, 'vinyl', 'Meget god', 120.00, '2020-11-14', 'Reol C-4'),  -- copy id 73, London Calling
  (53, 'cd', 'Meget god', 60.00, '2019-05-13', 'Reol C-2'),  -- copy id 74, London Calling
  (54, 'vinyl', 'God', 299.00, '2024-06-25', 'Reol T-3'),  -- copy id 75, Remain in Light
  (55, 'vinyl', 'Mint', 279.00, '2023-02-16', 'Reol K-1'),  -- copy id 76, Hounds of Love
  (56, 'vinyl', 'Rimelig', 249.00, '2022-11-03', 'Reol M-1'),  -- copy id 77, Mezzanine
  (56, 'cd', 'Mint', 40.00, '2022-04-27', 'Reol M-2'),  -- copy id 78, Mezzanine
  (57, 'vinyl', 'Mint', 199.00, '2021-08-22', 'Reol T-2'),  -- copy id 79, 1989
  (58, 'vinyl', 'God', 299.00, '2023-06-06', 'Reol B-1'),  -- copy id 80, When We All Fall Asleep, Where Do We Go?
  (59, 'vinyl', 'Mint', 179.00, '2023-02-19', 'Reol L-3'),  -- copy id 81, Born to Die
  (59, 'cd', 'Meget god', 99.00, '2025-07-23', 'Reol L-1'),  -- copy id 82, Born to Die
  (60, 'vinyl', 'Rimelig', 199.00, '2020-05-28', 'Reol B-1'),  -- copy id 83, For Emma, Forever Ago
  (61, 'vinyl', 'Rimelig', 120.00, '2024-09-14', 'Reol F-3'),  -- copy id 84, Fleet Foxes
  (62, 'vinyl', 'God', 150.00, '2024-01-28', 'Reol C-4'),  -- copy id 85, Disintegration
  (62, 'cd', 'God', 40.00, '2025-06-21', 'Reol C-2'),  -- copy id 86, Disintegration
  (63, 'vinyl', 'Meget god', 279.00, '2021-09-21', 'Reol D-4'),  -- copy id 87, Violator
  (64, 'vinyl', 'Meget god', 299.00, '2025-10-09', 'Reol O-2'),  -- copy id 88, (What's the Story) Morning Glory?
  (65, 'vinyl', 'God', 150.00, '2023-08-08', 'Reol B-4'),  -- copy id 89, Parklife
  (65, 'cd', 'Meget god', 75.00, '2019-08-28', 'Reol B-2'),  -- copy id 90, Parklife
  (66, 'vinyl', 'Meget god', 299.00, '2022-06-26', 'Reol D-3'),  -- copy id 91, Future Nostalgia
  (67, 'vinyl', 'God', 229.00, '2023-09-01', 'Reol N-2');  -- copy id 92, Wild Is the Wind

-- Borrowers (fictional): (username, name, email, phone)
INSERT INTO borrower (username, name, email, phone) VALUES
  ('luna', 'Luna Jensen', 'luna.jensen@mail.dk', '+45 22 33 44 55'),  -- id 1
  ('mads', 'Mads Sørensen', 'mads.sorensen@mail.dk', '+45 60 24 13 45'),  -- id 2
  ('alberte', 'Alberte Thomsen', 'alberte.thomsen@mail.dk', '+45 35 38 27 23'),  -- id 3
  ('louis', 'Louis Jakobsen', 'louis.jakobsen@mail.dk', '+45 54 21 85 64'),  -- id 4
  ('freja', 'Freja Kjær', 'freja.kjaer@mail.dk', '+45 22 13 21 37'),  -- id 5
  ('oscar', 'Oscar Christensen', 'oscar.christensen@mail.dk', '+45 34 74 87 13'),  -- id 6
  ('ida', 'Ida Kristensen', 'ida.kristensen@mail.dk', '+45 55 35 93 99'),  -- id 7
  ('william', 'William Mortensen', 'william.mortensen@mail.dk', '+45 54 63 38 67'),  -- id 8
  ('clara', 'Clara Dahl', 'clara.dahl@mail.dk', '+45 57 45 10 30'),  -- id 9
  ('noah', 'Noah Pedersen', 'noah.pedersen@mail.dk', '+45 47 53 45 29'),  -- id 10
  ('emma', 'Emma Petersen', 'emma.petersen@mail.dk', '+45 33 53 23 21'),  -- id 11
  ('victor', 'Victor Johansen', 'victor.johansen@mail.dk', '+45 44 22 55 54'),  -- id 12
  ('sofie', 'Sofie Frandsen', 'sofie.frandsen@mail.dk', '+45 58 43 15 68'),  -- id 13
  ('malthe', 'Malthe Nielsen', 'malthe.nielsen@mail.dk', '+45 54 25 58 20'),  -- id 14
  ('anna', 'Anna Rasmussen', 'anna.rasmussen@mail.dk', '+45 55 47 90 89'),  -- id 15
  ('lucas', 'Lucas Christiansen', 'lucas.christiansen@mail.dk', '+45 43 83 34 18'),  -- id 16
  ('ella', 'Ella Lauridsen', 'ella.lauridsen@mail.dk', '+45 22 94 39 47'),  -- id 17
  ('carl', 'Carl Lund', 'carl.lund@mail.dk', '+45 25 39 22 58'),  -- id 18
  ('josefine', 'Josefine Larsen', 'josefine.larsen@mail.dk', '+45 37 68 91 56'),  -- id 19
  ('emil', 'Emil Olsen', 'emil.olsen@mail.dk', '+45 30 57 55 36'),  -- id 20
  ('karla', 'Karla Knudsen', 'karla.knudsen@mail.dk', '+45 37 99 97 92'),  -- id 21
  ('magnus', 'Magnus Skov', 'magnus.skov@mail.dk', '+45 24 87 91 31'),  -- id 22
  ('laura', 'Laura Andersen', 'laura.andersen@mail.dk', '+45 54 41 30 69'),  -- id 23
  ('frederik', 'Frederik Madsen', 'frederik.madsen@mail.dk', '+45 44 44 91 98'),  -- id 24
  ('agnes', 'Agnes Møller', 'agnes.moller@mail.dk', '+45 55 38 97 51'),  -- id 25
  ('august', 'August Bach', 'august.bach@mail.dk', '+45 23 39 14 50'),  -- id 26
  ('mathilde', 'Mathilde Hansen', 'mathilde.hansen@mail.dk', '+45 45 44 18 37'),  -- id 27
  ('elias', 'Elias Jørgensen', 'elias.jorgensen@mail.dk', '+45 56 50 37 93'),  -- id 28
  ('asta', 'Asta Poulsen', 'asta.poulsen@mail.dk', '+45 51 60 92 68'),  -- id 29
  ('valdemar', 'Valdemar Holm', 'valdemar.holm@mail.dk', '+45 29 43 27 41'),  -- id 30
  ('nanna', 'Nanna Jensen', 'nanna.jensen@mail.dk', '+45 55 78 43 84'),  -- id 31
  ('anton', 'Anton Sørensen', 'anton.sorensen@mail.dk', '+45 47 84 61 56'),  -- id 32
  ('liva', 'Liva Thomsen', 'liva.thomsen@mail.dk', '+45 34 27 75 73'),  -- id 33
  ('sebastian', 'Sebastian Jakobsen', 'sebastian.jakobsen@mail.dk', '+45 25 16 24 29'),  -- id 34
  ('marie', 'Marie Kjær', 'marie.kjaer@mail.dk', '+45 60 30 97 64'),  -- id 35
  ('theo', 'Theo Christensen', 'theo.christensen@mail.dk', '+45 58 18 59 58'),  -- id 36
  ('signe', 'Signe Kristensen', 'signe.kristensen@mail.dk', '+45 58 69 77 42'),  -- id 37
  ('felix', 'Felix Mortensen', 'felix.mortensen@mail.dk', '+45 55 11 97 24'),  -- id 38
  ('caroline', 'Caroline Dahl', 'caroline.dahl@mail.dk', '+45 54 44 92 53'),  -- id 39
  ('johan', 'Johan Pedersen', 'johan.pedersen@mail.dk', '+45 27 47 65 30'),  -- id 40
  ('esther', 'Esther Petersen', 'esther.petersen@mail.dk', '+45 49 10 43 74'),  -- id 41
  ('aksel', 'Aksel Johansen', 'aksel.johansen@mail.dk', '+45 31 74 23 90'),  -- id 42
  ('rosa', 'Rosa Frandsen', 'rosa.frandsen@mail.dk', '+45 39 91 74 87'),  -- id 43
  ('kasper', 'Kasper Nielsen', 'kasper.nielsen@mail.dk', '+45 32 29 57 30'),  -- id 44
  ('silje', 'Silje Rasmussen', 'silje.rasmussen@mail.dk', '+45 54 77 10 86'),  -- id 45
  ('jonas', 'Jonas Christiansen', 'jonas.christiansen@mail.dk', '+45 40 72 12 24'),  -- id 46
  ('maja', 'Maja Lauridsen', 'maja.lauridsen@mail.dk', '+45 43 49 40 17'),  -- id 47
  ('rasmus', 'Rasmus Lund', 'rasmus.lund@mail.dk', '+45 35 82 20 20'),  -- id 48
  ('olivia', 'Olivia Larsen', 'olivia.larsen@mail.dk', '+45 51 18 78 26'),  -- id 49
  ('nikolaj', 'Nikolaj Olsen', 'nikolaj.olsen@mail.dk', '+45 28 94 70 80'),  -- id 50
  ('cecilie', 'Cecilie Knudsen', 'cecilie.knudsen@mail.dk', '+45 30 43 77 87'),  -- id 51
  ('tobias', 'Tobias Skov', 'tobias.skov@mail.dk', '+45 47 37 79 98'),  -- id 52
  ('helena', 'Helena Andersen', 'helena.andersen@mail.dk', '+45 32 49 61 95'),  -- id 53
  ('mikkel', 'Mikkel Madsen', 'mikkel.madsen@mail.dk', '+45 61 57 66 76'),  -- id 54
  ('vilma', 'Vilma Møller', 'vilma.moller@mail.dk', '+45 48 25 41 38');  -- id 55

-- Active loans. Dates are relative to today, so the data never goes out of date.
-- due_date = loan_date + 30 days (+ 30 more if extended). Some are overdue on purpose.
INSERT INTO loan (borrower_id, loan_date, due_date, extended) VALUES
  (1, CURRENT_DATE - 11, CURRENT_DATE + 19, false),  -- loan id 1, Luna Jensen
  (1, CURRENT_DATE - 25, CURRENT_DATE + 35, true),  -- loan id 2, Luna Jensen
  (1, CURRENT_DATE - 47, CURRENT_DATE - 17, false),  -- loan id 3, Luna Jensen
  (2, CURRENT_DATE - 5, CURRENT_DATE + 25, false),  -- loan id 4, Mads Sørensen
  (3, CURRENT_DATE - 14, CURRENT_DATE + 16, false),  -- loan id 5, Alberte Thomsen
  (3, CURRENT_DATE - 14, CURRENT_DATE + 16, false),  -- loan id 6, Alberte Thomsen
  (4, CURRENT_DATE - 2, CURRENT_DATE + 28, false),  -- loan id 7, Louis Jakobsen
  (5, CURRENT_DATE - 29, CURRENT_DATE + 1, false),  -- loan id 8, Freja Kjær
  (6, CURRENT_DATE - 40, CURRENT_DATE + 20, true),  -- loan id 9, Oscar Christensen
  (7, CURRENT_DATE - 8, CURRENT_DATE + 22, false),  -- loan id 10, Ida Kristensen
  (8, CURRENT_DATE - 19, CURRENT_DATE + 11, false),  -- loan id 11, William Mortensen
  (8, CURRENT_DATE - 19, CURRENT_DATE + 11, false),  -- loan id 12, William Mortensen
  (9, CURRENT_DATE - 33, CURRENT_DATE - 3, false),  -- loan id 13, Clara Dahl
  (10, CURRENT_DATE - 3, CURRENT_DATE + 27, false),  -- loan id 14, Noah Pedersen
  (11, CURRENT_DATE - 22, CURRENT_DATE + 8, false),  -- loan id 15, Emma Petersen
  (12, CURRENT_DATE - 12, CURRENT_DATE + 18, false),  -- loan id 16, Victor Johansen
  (13, CURRENT_DATE - 6, CURRENT_DATE + 24, false),  -- loan id 17, Sofie Frandsen
  (14, CURRENT_DATE - 27, CURRENT_DATE + 33, true),  -- loan id 18, Malthe Nielsen
  (15, CURRENT_DATE - 9, CURRENT_DATE + 21, false),  -- loan id 19, Anna Rasmussen
  (16, CURRENT_DATE - 16, CURRENT_DATE + 14, false),  -- loan id 20, Lucas Christiansen
  (17, CURRENT_DATE - 1, CURRENT_DATE + 29, false),  -- loan id 21, Ella Lauridsen
  (18, CURRENT_DATE - 21, CURRENT_DATE + 9, false),  -- loan id 22, Carl Lund
  (19, CURRENT_DATE - 4, CURRENT_DATE + 26, false),  -- loan id 23, Josefine Larsen
  (20, CURRENT_DATE - 13, CURRENT_DATE + 17, false),  -- loan id 24, Emil Olsen
  (21, CURRENT_DATE - 2, CURRENT_DATE + 28, false),  -- loan id 25, Karla Knudsen
  (22, CURRENT_DATE - 13, CURRENT_DATE + 17, false),  -- loan id 26, Magnus Skov
  (23, CURRENT_DATE - 24, CURRENT_DATE + 6, false),  -- loan id 27, Laura Andersen
  (24, CURRENT_DATE - 15, CURRENT_DATE + 15, false),  -- loan id 28, Frederik Madsen
  (25, CURRENT_DATE - 15, CURRENT_DATE + 15, false),  -- loan id 29, Agnes Møller
  (26, CURRENT_DATE - 0, CURRENT_DATE + 60, true),  -- loan id 30, August Bach
  (27, CURRENT_DATE - 7, CURRENT_DATE + 23, false),  -- loan id 31, Mathilde Hansen
  (28, CURRENT_DATE - 7, CURRENT_DATE + 23, false),  -- loan id 32, Elias Jørgensen
  (29, CURRENT_DATE - 18, CURRENT_DATE + 12, false),  -- loan id 33, Asta Poulsen
  (30, CURRENT_DATE - 17, CURRENT_DATE + 13, false),  -- loan id 34, Valdemar Holm
  (31, CURRENT_DATE - 13, CURRENT_DATE + 17, false),  -- loan id 35, Nanna Jensen
  (32, CURRENT_DATE - 17, CURRENT_DATE + 13, false),  -- loan id 36, Anton Sørensen
  (33, CURRENT_DATE - 22, CURRENT_DATE + 8, false),  -- loan id 37, Liva Thomsen
  (34, CURRENT_DATE - 9, CURRENT_DATE + 21, false),  -- loan id 38, Sebastian Jakobsen
  (35, CURRENT_DATE - 3, CURRENT_DATE + 27, false),  -- loan id 39, Marie Kjær
  (36, CURRENT_DATE - 10, CURRENT_DATE + 50, true),  -- loan id 40, Theo Christensen
  (37, CURRENT_DATE - 17, CURRENT_DATE + 13, false),  -- loan id 41, Signe Kristensen
  (38, CURRENT_DATE - 22, CURRENT_DATE + 8, false),  -- loan id 42, Felix Mortensen
  (39, CURRENT_DATE - 6, CURRENT_DATE + 24, false),  -- loan id 43, Caroline Dahl
  (40, CURRENT_DATE - 8, CURRENT_DATE + 22, false),  -- loan id 44, Johan Pedersen
  (41, CURRENT_DATE - 24, CURRENT_DATE + 6, false),  -- loan id 45, Esther Petersen
  (42, CURRENT_DATE - 9, CURRENT_DATE + 21, false),  -- loan id 46, Aksel Johansen
  (43, CURRENT_DATE - 26, CURRENT_DATE + 4, false),  -- loan id 47, Rosa Frandsen
  (44, CURRENT_DATE - 7, CURRENT_DATE + 23, false),  -- loan id 48, Kasper Nielsen
  (45, CURRENT_DATE - 11, CURRENT_DATE + 19, false),  -- loan id 49, Silje Rasmussen
  (46, CURRENT_DATE - 5, CURRENT_DATE + 25, false),  -- loan id 50, Jonas Christiansen
  (47, CURRENT_DATE - 9, CURRENT_DATE + 21, false),  -- loan id 51, Maja Lauridsen
  (48, CURRENT_DATE - 0, CURRENT_DATE + 30, false);  -- loan id 52, Rasmus Lund

-- Which copy each loan contains: (loan_id, album_copy_id)
INSERT INTO loan_item (loan_id, album_copy_id) VALUES
  (1, 6),  -- Lemonade
  (2, 8),  -- To Pimp a Butterfly
  (3, 4),  -- Rumours
  (4, 10),  -- Kind of Blue
  (5, 14),  -- OK Computer
  (6, 16),  -- Nevermind
  (7, 18),  -- Thriller
  (8, 20),  -- Back to Black
  (9, 21),  -- Discovery
  (10, 27),  -- Dummy
  (11, 29),  -- 21
  (12, 28),  -- Blue
  (13, 32),  -- Purple Rain
  (14, 35),  -- Arrival
  (15, 11),  -- The Dark Side of the Moon
  (16, 33),  -- Unknown Pleasures
  (17, 25),  -- Is This It
  (18, 31),  -- What's Going On
  (19, 24),  -- Back in Black
  (20, 49),  -- Værsgo
  (21, 57),  -- AM
  (22, 60),  -- Funeral
  (23, 44),  -- Homogenic
  (24, 5),  -- Rumours
  (25, 12),  -- Wish You Were Here
  (26, 15),  -- In Rainbows
  (27, 37),  -- Exodus
  (28, 40),  -- Led Zeppelin IV
  (29, 43),  -- Songs in the Key of Life
  (30, 45),  -- Ágætis byrjun
  (31, 48),  -- Gasolin' 3
  (32, 51),  -- Frengers
  (33, 53),  -- Guitar Gangsters & Cadillac Blood
  (34, 56),  -- Hunting High and Low
  (35, 59),  -- Whatever People Say I Am, That's What I'm Not
  (36, 61),  -- Channel Orange
  (37, 64),  -- Lonerism
  (38, 67),  -- Trans-Europe Express
  (39, 69),  -- Born to Run
  (40, 72),  -- A Night at the Opera
  (41, 75),  -- Remain in Light
  (42, 77),  -- Mezzanine
  (43, 80),  -- When We All Fall Asleep, Where Do We Go?
  (44, 83),  -- For Emma, Forever Ago
  (45, 85),  -- Disintegration
  (46, 88),  -- (What's the Story) Morning Glory?
  (47, 91),  -- Future Nostalgia
  (48, 23),  -- Random Access Memories
  (49, 36),  -- A Love Supreme
  (50, 39),  -- The Rise and Fall of Ziggy Stardust and the Spiders from Mars
  (51, 41),  -- Sticky Fingers
  (52, 47);  -- Body Talk
