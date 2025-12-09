SELECT id, title, content, date, author FROM forum_posts WHERE date >= '2048-04-01' AND date < '2048-05-01' AND (title ILIKE '%emptystack%'
    OR content ILIKE '%emptystack%');
    smart-money-44

    -- Step 2: Get the last name of the person who wrote that post
SELECT fa.username, fa.first_name, fa.last_name FROM forum_posts fp JOIN forum_accounts fa ON fp.author = fa.username WHERE fp.date >= '2048-04-01' AND fp.date < '2048-05-01' AND (fp.title ILIKE '%emptystack%' OR fp.content ILIKE '%emptystack%');
Brad Steele

-- Step 3: Find all forum accounts with that same last name
SELECT * FROM forum_accounts WHERE last_name = (SELECT fa.last_name FROM forum_posts fp JOIN forum_accounts fa ON fp.author = fa.username WHERE fp.date >= '2048-04-01' AND fp.date < '2048-05-01' AND (fp.title ILIKE '%emptystack%' OR fp.content ILIKE '%emptystack%') LIMIT 1);
Andrew, Kevin

-- Step 4: Find all EmptyStack employee accounts with that last name
SELECT * FROM emptystack_accounts ea WHERE ea.last_name = (SELECT fa.last_name FROM forum_posts fp JOIN forum_accounts fa ON fp.author = fa.username WHERE fp.date >= '2048-04-01' AND fp.date < '2048-05-01' AND (fp.title ILIKE '%emptystack%' OR fp.content ILIKE '%emptystack%') LIMIT 1);

-- Step 4b: Find the user who has BOTH a forum account and an EmptyStack account
SELECT ea. * FROM emptystack_accounts ea JOIN forum_accounts fa ON ea.username = fa.username;



SELECT id, "from", "to", subject, body FROM emptystack_messages WHERE body ILIKE '%self-driving%' OR body ILIKE '%self driving%' OR body ILIKE '%taxi%';


SELECT username, password, first_name, last_name FROM emptystack_accounts WHERE username = 'your-boss-99';



SELECT id, code FROM emptystack_projects WHERE code = 'Deploy Project TAXI by end of week. We need this out ASAP.';





  




