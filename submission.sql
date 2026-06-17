-- Get forum_posts schema.
\d forum_posts

-- Search for the author who mentioned "Emptystack" in a post in April 2048. Use ILIKE for broader search parameters. read content to determine which author is correct.  
SELECT author, content FROM forum_posts WHERE content ILIKE '%emptystack%' AND date BETWEEN '2048-04-01' AND '2048-05-01';
-- Answer: author: 'smart-money-44'

-- Get forum_accounts schema
\d forum_accounts

-- Search for all details regarding the author of the post.
SELECT * FROM forum_accounts WHERE username = 'smart-money-44';
-- Answer: name: 'Brad Steele'  

-- Search for other users with lastname 'Steele'. Use ILIKE incase of typos. 
SELECT * FROM forum_accounts WHERE last_name ILIKE 'Steele';
-- Answer: first_name: Andrew, Kevin, Brad 

-- Get emptystack_accounts details
\d emptystack_accounts

-- Search emptystack_accounts for Andrew or Kevin Steele
SELECT * FROM emptystack_accounts WHERE last_name ILIKE 'Steele';
-- Answer: 'Andrew Steele' username: triple-cart-38 password: password456

-- Access `node mainframe` via terminal. Input username + password. 
-- psql -f emptystack.sql
-- \d mainframe_override for updated details
-- \d emptystack_messages for details

-- Search for any messages with subject lines including mentions of 'taxi'
SELECT * FROM emptystack_messages WHERE subject ILIKE '%taxi%';  
-- Confirmed message sent to triple-cart-38 from username: 'your-boss-99

--\d emptystack_accounts for details

SELECT * FROM emptystack_accounts WHERE username = 'your-boss-99';
-- Answer: name: Skylar Singer username: 'your-boss-99' password: 'notagaincarter' (lol, damnit carter!)

-- \d emptystack_projects for details
-- Search for project with secret code TAXI derived from message body. 
SELECT * FROM emptystack_projects WHERE code = 'TAXI';
-- Answer: TAXI project id: 'DczE0v2b'

-- node mainframe -stop
-- username: your-boss-99
-- password: notagaincarter
-- project id: DczE0v2b
