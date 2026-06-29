

-- 1.	Total Seats in Indian Constituency 
Select count(Parliament_Constituency) As Total_Seats from constituencywise_results

-- 2.	What is the total numbers of seats available in each states?
 
 Select s.State,COUNT(cr.parliament_constituency) as No_of_Seats from constituencywise_results cr
 JOIN statewise_results sr ON sr.Parliament_Constituency=cr.Parliament_Constituency
 JOIN states s ON s.State_ID=sr.State_ID
 GROUP BY s.State
 Order by No_of_Seats desc

 -- 3.	Total Seats won by N.D.A. Allainz
 SELECT 
	SUM(
		CASE
		WHEN party in ('Bharatiya Janata Party - BJP', 
                'Telugu Desam - TDP', 
				'Janata Dal  (United) - JD(U)',
                'Shiv Sena - SHS', 
                'AJSU Party - AJSUP', 
                'Apna Dal (Soneylal) - ADAL', 
                'Asom Gana Parishad - AGP',
                'Hindustani Awam Morcha (Secular) - HAMS', 
                'Janasena Party - JnP', 
				'Janata Dal  (Secular) - JD(S)',
                'Lok Janshakti Party(Ram Vilas) - LJPRV', 
                'Nationalist Congress Party - NCP',
                'Rashtriya Lok Dal - RLD', 
                'Sikkim Krantikari Morcha - SKM'
				) Then [Won]
			ELSE 0
		END) AS Tota_NDA_SEATS_Won
From partywise_results

-- 4.	Seats won by NDA Alliance parties

Select Party as Party_Name,
	   Won from partywise_results
	where Party IN ('Bharatiya Janata Party - BJP', 
                'Telugu Desam - TDP', 
				'Janata Dal  (United) - JD(U)',
                'Shiv Sena - SHS', 
                'AJSU Party - AJSUP', 
                'Apna Dal (Soneylal) - ADAL', 
                'Asom Gana Parishad - AGP',
                'Hindustani Awam Morcha (Secular) - HAMS', 
                'Janasena Party - JnP', 
				'Janata Dal  (Secular) - JD(S)',
                'Lok Janshakti Party(Ram Vilas) - LJPRV', 
                'Nationalist Congress Party - NCP',
                'Rashtriya Lok Dal - RLD', 
                'Sikkim Krantikari Morcha - SKM'
				)
	Order By Won desc

-- 5.	Total Seats won by INDI Alliance
Select 
	SUM(
		CASE
		WHEN party IN (
                'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
				) Then [Won]
				Else 0
			END) as Total_Seats_Won
From partywise_results

-- 6 Seats won by INDI Alliance party

Select Party, sum(won) as No_of_Seats from partywise_results
where party in (
                'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
				)
	Group by party
	Order By No_of_Seats desc

 -- 7 Add a column to partywise_results Table named Party_Allaiance 
 
ALTER TABLE partywise_results
ADD Party_Allaiance VARCHAR(50)

Update partywise_results
SET Party_Allaiance = 'OTHER'
where Party_Allaiance = 'Indipendent'

SELECT party_allaiance,Sum(Won) as Total_Seats from partywise_results
group by party_allaiance

-- 8.	Find Winning Candidate Name, Party Name,Party Allaince, Total Votes and Margin of any states or constituency

SELECT 
cr.winning_candidate,
pr.Party,
pr.party_allaiance,
cr.Total_Votes,
cr.margin,
s.state,
cr.Constituency_Name
From constituencywise_results cr
JOIN partywise_results pr ON cr.Party_ID=pr.Party_ID
JOIN statewise_results sr ON sr.Parliament_Constituency=cr.Parliament_Constituency
JOIN states s ON s.State_ID=sr.State_ID
where s.State='Bihar'

-- 9.	What is the distribution of EVM Votes against Postal Votes in a specific constituency

select 
cd.candidate,
cr.constituency_name, 
cd.evm_votes, 
cd.postal_votes,
cd.Total_Votes
from constituencywise_details cd
LEFT JOIN constituencywise_results cr ON cd.constituency_id=cr.constituency_id
where cr.constituency_name ='Hazaribagh'

--- 10.	Which party won the most seats in a state and how many seats did each party won

SELECT pr.Party,count(cr.constituency_name) as Total_seats from partywise_results pr
JOIN constituencywise_results cr ON cr.Party_ID=pr.Party_ID
JOIN statewise_results sr ON sr.Parliament_Constituency = cr.Parliament_Constituency
JOIN states s ON s.State_ID=sr.State_ID
where s.state='Maharashtra'
Group by pr.Party
ORDER By COUNT(cr.constituency_name) desc

-- 11.	(a) What is the total no of seats won by each allaince in specific state for india in election 2024
-- 11.	(b) What is the total no of seats won by each allaince in each state for india in election 2024
SELECT s.State,
SUM(CASE WHEN pr.Party_Allaiance = 'I.N.D.I. Alliance' THEN 1 ELSE 0 END) as INDI_ALL,
SUM(CASE WHEN pr.Party_Allaiance = 'N.D.A. Alliance' THEN 1 ELSE 0 END) as NDA_ALL,
SUM(CASE WHEN pr.Party_Allaiance = 'OTHER' THEN 1 ELSE 0 END) as NDA_ALL
from partywise_results pr
JOIN constituencywise_results cr ON cr.Party_ID=pr.Party_ID
JOIN statewise_results sr ON sr.Parliament_Constituency = cr.Parliament_Constituency
JOIN states s ON s.State_ID=sr.State_ID
where s.state='Maharashtra'
Group by s.State
ORDER By COUNT(cr.constituency_name) desc

-- 11.	(b) What is the total no of seats won by each allaince in each state for india in election 2024
SELECT s.State,
SUM(CASE WHEN pr.Party_Allaiance = 'I.N.D.I. Alliance' THEN 1 ELSE 0 END) as INDI_ALL,
SUM(CASE WHEN pr.Party_Allaiance = 'N.D.A. Alliance' THEN 1 ELSE 0 END) as NDA_ALL,
SUM(CASE WHEN pr.Party_Allaiance = 'OTHER' THEN 1 ELSE 0 END) as Others
from partywise_results pr
JOIN constituencywise_results cr ON cr.Party_ID=pr.Party_ID
JOIN statewise_results sr ON sr.Parliament_Constituency = cr.Parliament_Constituency
JOIN states s ON s.State_ID=sr.State_ID
Group by s.State

-- 12.	Which Candidate have recieved the highest no of EVM votes in each constituency

SELECT top 10
cr.Constituency_Name,
cd.Constituency_ID,
cd.candidate,
cd.EVM_Votes
from constituencywise_details cd
JOIN  constituencywise_results cr ON cr.Constituency_ID=cd.Constituency_ID
where cd.EVM_Votes =
	(Select MAX(cd1.EVM_Votes)
	from constituencywise_details cd1
	where cd1.Constituency_ID=cd.Constituency_ID)
Order by cd.EVM_Votes desc
--  Need to be rechecked and understand the nested querry

-- 13.	We need to get the winning candidate and runner up candidate for each constituency in specified state

WITH Winner AS (
	select 
	cd.Constituency_ID,
	cd.Candidate,cd.Total_Votes,
	ROW_NUMBER() OVER (Partition by cd.constituency_id order by cd.total_votes desc) as Ranked
	From constituencywise_details cd
	join constituencywise_results cr on cr.Constituency_ID=cd.Constituency_ID
	join statewise_results sr on sr.Parliament_Constituency=cr.Parliament_Constituency
	join states s on s.State_ID=sr.State_ID
	where s.State='Maharashtra'
)
Select 
cr.constituency_Name,
MAX(CASE when w.Ranked =1 THEN w.candidate END) AS Winning_Candidate,
Max(Case when w.Ranked =2 Then w.candidate END) As Runner_up
FROM Winner w
JOIN constituencywise_results cr ON cr.constituency_id = w.constituency_id
group by cr.constituency_Name
Order by constituency_Name

-- 12 For the state of Maharashtra, what are the total number of seats,
--	total number of candidates, total number of parties, total votes (including EVM and postal), 
--	and the breakdown of EVM and postal votes?
select * From constituencywise_details

SELECT 
	COUNT(DISTINCT cd.Constituency_ID) as Total_Seats,
	COUNT(DISTINCT cd.Candidate) as Total_candidates,
	COUNT(DISTINCT cd.Party) as Total_Parties,
	SUM(cd.EVM_Votes) as Total_EVM_Votes,
	SUM(cd.Postal_Votes) as Total_Postal_Votes,
	SUM(cd.Total_Votes) as Total_Votes
from constituencywise_details cd
JOIN constituencywise_results cr on cd.Constituency_ID=cr.Constituency_ID
JOIN statewise_results sr ON cr.Parliament_Constituency=sr.Parliament_Constituency
JOIN states s ON sr.State_ID=s.State_ID
where s.State='Jharkhand'

