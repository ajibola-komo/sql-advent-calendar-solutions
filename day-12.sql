-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

with get_count_per_user as(
    select sent_at::date as sent_date, sender_id, COUNT(sender_id) as total_sent
    from npn_messages
    GROUP by sent_at::date, sender_id
), get_others as(
select sent_date, sender_id, DENSE_RANK() over(
  partition by sent_date
  order by total_sent desc
) as RANK
  from get_count_per_user)
  select sent_date, sender_id, RANK from get_others
  where RANK = 1;
