CREATE DATABASE llm_analytics;

USE llm_analytics;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    email VARCHAR(150),
    country VARCHAR(100),
    plan VARCHAR(30),
    signup_date DATE
);

INSERT INTO users
(user_id, user_name, email, country, plan, signup_date)
VALUES
(1, 'Ramya', 'ramya@gmail.com', 'India', 'Pro', '2025-01-10'),
(2, 'Arun', 'arun@gmail.com', 'USA', 'Free', '2025-02-15'),
(3, 'Priya', 'priya@gmail.com', 'India', 'Pro', '2025-03-20'),
(4, 'Kumar', 'kumar@gmail.com', 'UK', 'Basic', '2025-04-12'),
(5, 'Divya', 'divya@gmail.com', 'Canada', 'Free', '2025-05-18'),
(6, 'John', 'john@gmail.com', 'USA', 'Pro', '2025-06-25'),
(7, 'Meena', 'meena@gmail.com', 'India', 'Basic', '2025-07-10'),
(8, 'David', 'david@gmail.com', 'Australia', 'Pro', '2025-08-05'),
(9, 'Sneha', 'sneha@gmail.com', 'Germany', 'Free', '2025-09-15'),
(10, 'Karthik', 'karthik@gmail.com', 'India', 'Pro', '2025-10-20');


CREATE TABLE models (
    model_id INT PRIMARY KEY,
    model_name VARCHAR(100),
    provider VARCHAR(100),
    model_type VARCHAR(50),
    context_window INT,
    cost_per_1k_tokens DECIMAL(10,6),
    release_date DATE
);

INSERT INTO models
(model_id, model_name, provider, model_type,
context_window, cost_per_1k_tokens, release_date)
VALUES
(1, 'GPT-4', 'OpenAI', 'LLM', 128000, 0.030000, '2023-03-14'),
(2, 'GPT-3.5', 'OpenAI', 'LLM', 16000, 0.002000, '2022-11-30'),
(3, 'Claude 3', 'Anthropic', 'LLM', 200000, 0.015000, '2024-03-04'),
(4, 'Gemini Pro', 'Google', 'LLM', 1000000, 0.001250, '2023-12-06'),
(5, 'Llama 3', 'Meta', 'LLM', 8000, 0.000500, '2024-04-18'),
(6, 'Whisper', 'OpenAI', 'Speech', 16000, 0.006000, '2022-09-21'),
(7, 'DALL-E 3', 'OpenAI', 'Image', 4000, 0.040000, '2023-10-01'),
(8, 'Mistral Large', 'Mistral AI', 'LLM', 32000, 0.008000, '2024-02-26');


CREATE TABLE api_requests (
    request_id INT PRIMARY KEY,
    user_id INT,
    model_id INT,
    prompt_tokens INT,
    completion_tokens INT,
    latency_ms INT,
    status VARCHAR(30),
    request_ts DATETIME,

    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (model_id) REFERENCES models(model_id)
    );
    
    INSERT INTO api_requests
(request_id, user_id, model_id, prompt_tokens,
completion_tokens, latency_ms, status, request_ts)
VALUES
(1, 1, 1, 500, 300, 1200, 'success', '2025-10-01 09:00:00'),
(2, 2, 2, 200, 150, 800, 'success', '2025-10-01 10:00:00'),
(3, 3, 3, 700, 400, 1500, 'error', '2025-10-02 11:00:00'),
(4, 4, 4, 300, 200, 900, 'success', '2025-10-02 12:00:00'),
(5, 5, 1, 600, 350, 1300, 'success', '2025-10-03 13:00:00'),
(6, 6, 5, 250, 180, 750, 'error', '2025-10-03 14:00:00'),
(7, 7, 2, 400, 250, 1100, 'success', '2025-10-04 09:30:00'),
(8, 8, 3, 800, 500, 1700, 'success', '2025-10-04 10:30:00'),
(9, 9, 4, 350, 220, 950, 'error', '2025-10-05 11:30:00'),
(10, 10, 1, 900, 600, 2000, 'success', '2025-10-05 12:30:00'),
(11, 1, 3, 450, 280, 1000, 'success', '2025-10-06 09:00:00'),
(12, 2, 4, 550, 300, 1250, 'error', '2025-10-06 10:00:00'),
(13, 3, 1, 650, 400, 1400, 'success', '2025-10-07 11:00:00'),
(14, 4, 5, 300, 170, 850, 'success', '2025-10-07 12:00:00'),
(15, 5, 2, 500, 320, 1150, 'success', '2025-10-08 13:00:00'),
(16, 6, 3, 750, 450, 1600, 'error', '2025-10-08 14:00:00'),
(17, 7, 4, 400, 250, 1050, 'success', '2025-10-09 09:00:00'),
(18, 8, 1, 850, 550, 1800, 'success', '2025-10-09 10:00:00'),
(19, 9, 5, 350, 200, 950, 'success', '2025-10-10 11:00:00'),
(20, 10, 3, 950, 650, 2100, 'error', '2025-10-10 12:00:00');

CREATE TABLE datasets (
    dataset_id INT PRIMARY KEY,
    dataset_name VARCHAR(150),
    user_id INT,
    domain VARCHAR(100),
    row_count BIGINT,

    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO datasets
(dataset_id, dataset_name, user_id, domain, row_count)
VALUES
(1, 'Customer Dataset', 1, 'Finance', 10000),
(2, 'Sales Dataset', 2, 'Business', 25000),
(3, 'Healthcare Dataset', 3, 'Healthcare', 15000),
(4, 'Employee Dataset', 4, 'HR', 8000),
(5, 'Product Dataset', 5, 'E-commerce', 30000),
(6, 'Image Dataset', 6, 'Computer Vision', 50000),
(7, 'Text Dataset', 7, 'NLP', 20000),
(8, 'Financial Dataset', 8, 'Finance', 12000);

CREATE TABLE experiments (
    experiment_id INT PRIMARY KEY,
    user_id INT,
    model_id INT,
    dataset_id INT,
    accuracy DECIMAL(8,5),
    f1_score DECIMAL(8,5),
    status VARCHAR(30),
    experiment_date DATETIME,

    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (model_id) REFERENCES models(model_id),
    FOREIGN KEY (dataset_id) REFERENCES datasets(dataset_id)
);

INSERT INTO experiments
(experiment_id, user_id, model_id, dataset_id,
accuracy, f1_score, status, experiment_date)
VALUES
(1, 1, 1, 1, 0.95000, 0.93000, 'Completed', '2025-10-01 09:00:00'),
(2, 2, 2, 2, 0.87000, 0.85000, 'Completed', '2025-10-02 10:00:00'),
(3, 3, 3, 3, 0.92000, 0.91000, 'Completed', '2025-10-03 11:00:00'),
(4, 4, 4, 4, 0.89000, 0.88000, 'Running', '2025-10-04 12:00:00'),
(5, 5, 1, 5, 0.96000, 0.94000, 'Completed', '2025-10-05 13:00:00'),
(6, 6, 5, 6, 0.85000, 0.82000, 'Failed', '2025-10-06 14:00:00'),
(7, 7, 2, 7, 0.88000, 0.86000, 'Completed', '2025-10-07 09:00:00'),
(8, 8, 3, 8, 0.94000, 0.92000, 'Completed', '2025-10-08 10:00:00'),
(9, 9, 4, 1, 0.91000, 0.90000, 'Running', '2025-10-09 11:00:00'),
(10, 10, 1, 2, 0.97000, 0.95000, 'Completed', '2025-10-10 12:00:00');


CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY,
    request_id INT,
    rating INT,
    comment TEXT,

    FOREIGN KEY (request_id) REFERENCES api_requests(request_id)
);

INSERT INTO feedback
(feedback_id, request_id, rating, comment)
VALUES
(1, 1, 5, 'Excellent response'),
(2, 2, 4, 'Good response'),
(3, 3, 2, 'Response failed'),
(4, 4, 5, 'Very useful'),
(5, 5, 4, 'Good accuracy'),
(6, 6, 1, 'Request error'),
(7, 7, 5, 'Very helpful'),
(8, 8, 4, 'Fast response'),
(9, 9, 2, 'Poor experience'),
(10, 10, 5, 'Excellent output'),
(11, 11, 4, 'Good quality'),
(12, 12, 1, 'API error');

-- list all users on the pro plan

select * from users;

select * from users
where plan = "pro";

drop table users;

select model_name,provider,model_type from models
where model_type = "llm"
order by context_window desc;

drop table models;

select count(*) as total_requests
from api_requests;

select * from api_requests
where status = "error";

select distinct country 
from users;

select * from models
where cost_per_1k_tokens between 0.001 and 0.01;

select * from datasets
where row_count > 100000;

select * from users
where email like "%@gmail.com";

select * from api_requests
order by latency_ms asc
limit 5;
drop database llm_analytics;

 select round(avg(rating),2) 
 as avg_rating
 from feedback;
 
 select * from experiments
 where accuracy is null;
 
 select * from models
 where year(release_date)= 2024;
 
 select request_id ,prompt_tokens + completion_tokens 
 as total_tokens 
 from api_requests ;
 
 select plan,count(*) as total_users 
 from users
 group by plan;
 
 select * from users
 where signup_date between
 date_sub('2025-06-30',interval 90 day)
 and '2025-06-30';
 
 SELECT
    m.model_name,
    COUNT(a.request_id) AS total_requests,
    AVG(a.latency_ms) AS avg_latency
FROM models m
LEFT JOIN api_requests a
    ON m.model_id = a.model_id
GROUP BY m.model_id, m.model_name;

SELECT u.*
FROM users u
LEFT JOIN api_requests a
    ON u.user_id = a.user_id
WHERE a.request_id IS NULL;

SELECT *
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM api_requests a
    WHERE a.user_id = u.user_id
);

/*-Q18. Show total tokens used by each user. Return only users who used more than 5,000 tokens.

Concept: GROUP BY, HAVING*/

SELECT
    u.user_id,
    u.user_name,
    SUM(a.prompt_tokens + a.completion_tokens) AS total_tokens
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.user_name
HAVING SUM(a.prompt_tokens + a.completion_tokens) > 2000;

/*Calculate error rate for each model.
Concept: CASE WHEN, Conditional Aggregation*/

SELECT
    m.model_name,
    COUNT(a.request_id) AS total_requests,
    SUM(
        CASE
            WHEN a.status <> 'success' THEN 1
            ELSE 0
        END
    ) AS non_success_requests,

    ROUND(
        SUM(
            CASE
                WHEN a.status <> 'success' THEN 1
                ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(a.request_id), 0),
        2
    ) AS error_rate
FROM models m
LEFT JOIN api_requests a
    ON m.model_id = a.model_id
GROUP BY m.model_id, m.model_name;

/*Calculate total spend per user, highest to lowest.
Concept: JOIN, Expressions, ORDER BY*/

SELECT
    u.user_id,
    u.user_name,
    ROUND(
        SUM(
            (a.prompt_tokens + a.completion_tokens)
            / 1000.0 * m.cost_per_1k_tokens
        ),
        4
    ) AS total_spend
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
JOIN models m
    ON a.model_id = m.model_id
GROUP BY u.user_id, u.user_name
ORDER BY total_spend DESC;

/*For each provider, show number of models and average context_window.
Concept: GROUP BY, Aggregate Functions*/

SELECT
    provider,
    COUNT(*) AS total_models,
    AVG(context_window) AS avg_context_window
FROM models
GROUP BY provider;

/*List every experiment with user's name, model_name, and dataset name.
Concept: Multi-table JOIN*/

SELECT
    e.experiment_id,
    u.user_name,
    m.model_name,
    d.dataset_name
FROM experiments e
JOIN users u
    ON e.user_id = u.user_id
JOIN models m
    ON e.model_id = m.model_id
JOIN datasets d
    ON e.dataset_id = d.dataset_id;
    
   /* Which model has the highest average feedback rating?
Concept: JOIN Chain, AVG(), ORDER BY*/

SELECT
    m.model_name,
    AVG(f.rating) AS avg_rating
FROM feedback f
JOIN api_requests a
    ON f.request_id = a.request_id
JOIN models m
    ON a.model_id = m.model_id
GROUP BY m.model_id, m.model_name
ORDER BY avg_rating DESC
LIMIT 1;

/*Show number of API requests per month in YYYY-MM format.
Concept: Date Formatting, GROUP BY*/

SELECT
    DATE_FORMAT(request_ts, '%Y-%m') AS request_month,
    COUNT(*) AS total_requests
FROM api_requests
GROUP BY DATE_FORMAT(request_ts, '%Y-%m')
ORDER BY request_month;

/*Find users who have used 2 or more distinct models through API.
Concept: COUNT(DISTINCT), GROUP BY, HAVING*/

SELECT
    u.user_id,
    u.user_name,
    COUNT(DISTINCT a.model_id) AS total_models
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.user_name
HAVING COUNT(DISTINCT a.model_id) >= 2;

/*Find datasets that have never been used in any experiment.
Concept: LEFT JOIN, NOT IN*/

SELECT *
FROM datasets
WHERE dataset_id NOT IN (
    SELECT dataset_id
    FROM experiments
    WHERE dataset_id IS NOT NULL
);

/*using LEFT JOIN:*/

SELECT d.*
FROM datasets d
LEFT JOIN experiments e
    ON d.dataset_id = e.dataset_id
WHERE e.experiment_id IS NULL;

/*Categorize API requests based on latency and count each category.
Concept: CASE WHEN, GROUP BY*/

SELECT
    CASE
        WHEN latency_ms < 500 THEN 'Fast'
        WHEN latency_ms BETWEEN 500 AND 1500 THEN 'Moderate'
        ELSE 'Slow'
    END AS latency_category,
    COUNT(*) AS total_requests
FROM api_requests
GROUP BY latency_category;

/*Find the second-highest f1_score among completed experiments without LIMIT or OFFSET.
Concept: Subquery*/



SELECT MAX(f1_score) AS second_highest_f1
FROM experiments
WHERE status = 'completed'
AND f1_score < (
    SELECT MAX(f1_score)
    FROM experiments
    WHERE status = 'completed'
);

/*For each country, show number of users and API requests. Countries with zero requests must also appear.
Concept: LEFT JOIN, COUNT*/

SELECT
    u.country,
    COUNT(DISTINCT u.user_id) AS total_users,
    COUNT(a.request_id) AS total_requests
FROM users u
LEFT JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.country;

/*Find bad responses: feedback rating 2 or below.
Concept: JOIN, WHERE*/

SELECT
    m.model_name,
    a.prompt_tokens,
    a.latency_ms,
    f.comment
FROM feedback f
JOIN api_requests a
    ON f.request_id = a.request_id
JOIN models m
    ON a.model_id = m.model_id
WHERE f.rating <= 2;

/*Find users whose total spend is higher than the average spend per user.
Concept: CTE, Subquery, Aggregate Functions*/

WITH user_spend AS (
    SELECT
        u.user_id,
        u.user_name,
        COALESCE(
            SUM(
                (a.prompt_tokens + a.completion_tokens)
                / 1000.0 * m.cost_per_1k_tokens
            ), 0
        ) AS total_spend
    FROM users u
    LEFT JOIN api_requests a
        ON u.user_id = a.user_id
    LEFT JOIN models m
        ON a.model_id = m.model_id
    GROUP BY u.user_id, u.user_name
)
SELECT *
FROM user_spend
WHERE total_spend > (
    SELECT AVG(total_spend)
    FROM user_spend
);

/*Find duplicate email addresses.
Concept: GROUP BY, HAVING*/

SELECT
    email,
    COUNT(*) AS occurrences
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

/*For each user who made API requests, show most recent request time and number of days since that request.
Assume today is 2025-06-30.

Concept: MAX(), DATEDIFF()*/

SELECT
    u.user_id,
    u.user_name,
    MAX(a.request_ts) AS last_request_time,
    DATEDIFF(
        '2025-06-30',
        DATE(MAX(a.request_ts))
    ) AS days_since_request
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.user_name;

/*Calculate what percentage of all API requests came from each plan type.
Concept: JOIN, GROUP BY, Ratio Calculation*/

SELECT
    u.plan,
    COUNT(a.request_id) AS total_requests,
    ROUND(
        COUNT(a.request_id) * 100.0 /
        (SELECT COUNT(*) FROM api_requests),
        2
    ) AS request_percentage
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.plan;

/*Find users who own a dataset but have never run an experiment on any dataset.
Concept: EXISTS, NOT EXISTS*/

SELECT u.*
FROM users u
WHERE EXISTS (
    SELECT 1
    FROM datasets d
    WHERE d.user_id = u.user_id
)
AND NOT EXISTS (
    SELECT 1
    FROM experiments e
    WHERE e.user_id = u.user_id
);

/*Rank models by total tokens processed within each provider.
Concept: DENSE_RANK(), PARTITION BY*/

WITH model_tokens AS (
    SELECT
        m.model_id,
        m.model_name,
        m.provider,
        COALESCE(
            SUM(a.prompt_tokens + a.completion_tokens), 0
        ) AS total_tokens
    FROM models m
    LEFT JOIN api_requests a
        ON m.model_id = a.model_id
    GROUP BY
        m.model_id,
        m.model_name,
        m.provider
)
SELECT
    model_name,
    provider,
    total_tokens,
    DENSE_RANK() OVER (
        PARTITION BY provider
        ORDER BY total_tokens DESC
    ) AS model_rank
FROM model_tokens;

/*For each user, display every API request along with running total of tokens.
Concept: SUM() OVER(), Window Functions*/

SELECT
    user_id,
    request_id,
    request_ts,
    prompt_tokens + completion_tokens AS total_tokens,

    SUM(prompt_tokens + completion_tokens)
    OVER (
        PARTITION BY user_id
        ORDER BY request_ts, request_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total_tokens

FROM api_requests;

/*Calculate 3-request moving average latency for each model.
Concept: Window Frames, ROWS BETWEEN*/

SELECT
    model_id,
    request_id,
    latency_ms,

    ROUND(
        AVG(latency_ms) OVER (
            PARTITION BY model_id
            ORDER BY request_ts, request_id
            ROWS BETWEEN 2 PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS moving_avg_latency

FROM api_requests;

/*Find the first model each user ever called through API.
Concept: ROW_NUMBER(), PARTITION BY, ORDER BY*/

WITH first_model AS (
    SELECT
        user_id,
        model_id,
        request_ts,

        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY request_ts, request_id
        ) AS rn

    FROM api_requests
)
SELECT
    f.user_id,
    m.model_name,
    f.request_ts
FROM first_model f
JOIN models m
    ON f.model_id = m.model_id
WHERE f.rn = 1;

/*Calculate gap in days between consecutive API requests and average gap for each user.
Concept: LAG(), DATEDIFF(), Window Functions*/

WITH request_gaps AS (
    SELECT
        user_id,
        request_id,
        request_ts,

        LAG(request_ts) OVER (
            PARTITION BY user_id
            ORDER BY request_ts, request_id
        ) AS previous_request

    FROM api_requests
),
user_gaps AS (
    SELECT
        user_id,
        request_id,
        request_ts,
        previous_request,

        DATEDIFF(
            request_ts,
            previous_request
        ) AS gap_days

    FROM request_gaps
)
SELECT
    user_id,
    request_id,
    gap_days,

    AVG(gap_days) OVER (
        PARTITION BY user_id
    ) AS avg_gap_days

FROM user_gaps;

/*Find top 2 experiments based on f1_score in each dataset domain.
Concept: Top-N Per Group, DENSE_RANK()*/

WITH experiment_ranking AS (
    SELECT
        e.experiment_id,
        d.domain,
        e.f1_score,

        DENSE_RANK() OVER (
            PARTITION BY d.domain
            ORDER BY e.f1_score DESC
        ) AS experiment_rank

    FROM experiments e
    JOIN datasets d
        ON e.dataset_id = d.dataset_id
)
SELECT *
FROM experiment_ranking
WHERE experiment_rank <= 2;

/* Analysis: Find users who made API requests in two consecutive months.
Concept: Self JOIN, LAG(), Date Functions*/

WITH user_months AS (
    SELECT DISTINCT
        user_id,
        DATE_FORMAT(request_ts, '%Y-%m-01') AS request_month
    FROM api_requests
),
monthly_activity AS (
    SELECT
        user_id,
        request_month,

        LAG(request_month) OVER (
            PARTITION BY user_id
            ORDER BY request_month
        ) AS previous_month

    FROM user_months
)
SELECT DISTINCT user_id
FROM monthly_activity
WHERE DATE_ADD(
    CAST(previous_month AS DATE),
    INTERVAL 1 MONTH
) = CAST(request_month AS DATE);

/*Anomaly Detection: Find requests whose latency is more than twice the average latency of that model.
Concept: Window AVG(), Correlated Subquery*/

WITH model_latency AS (
    SELECT
        m.model_name,
        a.request_id,
        a.latency_ms,

        AVG(a.latency_ms) OVER (
            PARTITION BY a.model_id
        ) AS avg_model_latency

    FROM api_requests a
    JOIN models m
        ON a.model_id = m.model_id
)
SELECT
    model_name,
    latency_ms,
    ROUND(avg_model_latency, 2) AS avg_model_latency
FROM model_latency
WHERE latency_ms > 2 * avg_model_latency;

/*Month-over-Month Growth: Display total tokens processed per month and percentage change compared with previous month.
Concept: CTE, LAG(), Date Functions*/

WITH monthly_tokens AS (
    SELECT
        DATE_FORMAT(request_ts, '%Y-%m') AS request_month,

        SUM(prompt_tokens + completion_tokens)
        AS total_tokens

    FROM api_requests
    GROUP BY DATE_FORMAT(request_ts, '%Y-%m')
),
previous_month AS (
    SELECT
        request_month,
        total_tokens,

        LAG(total_tokens) OVER (
            ORDER BY request_month
        ) AS previous_tokens

    FROM monthly_tokens
)
SELECT
    request_month,
    total_tokens,
    previous_tokens,

    ROUND(
        (total_tokens - previous_tokens)
        * 100.0 / NULLIF(previous_tokens, 0),
        2
    ) AS growth_percentage

FROM previous_month;


/*Pivot API request data for each user.
Concept: CASE WHEN, Conditional Aggregation*/

SELECT
    u.user_id,
    u.user_name,

    SUM(
        CASE
            WHEN a.status = 'success' THEN 1
            ELSE 0
        END
    ) AS success_count,

    SUM(
        CASE
            WHEN a.status = 'error' THEN 1
            ELSE 0
        END
    ) AS error_count,

    SUM(
        CASE
            WHEN a.status = 'timeout' THEN 1
            ELSE 0
        END
    ) AS timeout_count

FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.user_name;

/*Divide users into 4 equal spend groups. Return only top quartile.
Concept: NTILE(), Window Functions*/

WITH user_spend AS (
    SELECT
        u.user_id,
        u.user_name,

        COALESCE(
            SUM(
                (a.prompt_tokens + a.completion_tokens)
                / 1000.0 * m.cost_per_1k_tokens
            ), 0
        ) AS total_spend

    FROM users u
    JOIN api_requests a
        ON u.user_id = a.user_id
    JOIN models m
        ON a.model_id = m.model_id
    GROUP BY u.user_id, u.user_name
),
spend_quartiles AS (
    SELECT
        *,
        NTILE(4) OVER (
            ORDER BY total_spend DESC
        ) AS spend_quartile
    FROM user_spend
)
SELECT *
FROM spend_quartiles
WHERE spend_quartile = 1;

/*Cohort Analysis: Group users by signup month and calculate how many made their first API request within 30 days of signing up.
Concept: Cohort Analysis, MIN(), DATEDIFF(), GROUP BY*/

WITH first_requests AS (
    SELECT
        user_id,
        MIN(request_ts) AS first_request_date
    FROM api_requests
    GROUP BY user_id
),
cohort_users AS (
    SELECT
        u.user_id,
        DATE_FORMAT(u.signup_date, '%Y-%m') AS cohort_month,
        f.first_request_date,

        DATEDIFF(
            DATE(f.first_request_date),
            u.signup_date
        ) AS days_to_first_request

    FROM users u
    LEFT JOIN first_requests f
        ON u.user_id = f.user_id
)
SELECT
    cohort_month,
    COUNT(*) AS total_users,

    SUM(
        CASE
            WHEN days_to_first_request BETWEEN 0 AND 30
            THEN 1
            ELSE 0
        END
    ) AS users_within_30_days

FROM cohort_users
GROUP BY cohort_month
ORDER BY cohort_month;

/*Generate every date in June 2025 and calculate API requests per date, including zero-request dates.
Concept: Recursive CTE, LEFT JOIN, Date Functions*/

WITH RECURSIVE calendar AS (
    SELECT DATE('2025-06-01') AS request_date

    UNION ALL

    SELECT DATE_ADD(request_date, INTERVAL 1 DAY)
    FROM calendar
    WHERE request_date < '2025-06-30'
)
SELECT
    c.request_date,
    COUNT(a.request_id) AS total_requests

FROM calendar c
LEFT JOIN api_requests a
    ON DATE(a.request_ts) = c.request_date

GROUP BY c.request_date
ORDER BY c.request_date;

/*Model Regression Check: Compare experiment accuracy with the same user's previous experiment on the same dataset.
Concept: LAG(), PARTITION BY Multiple Columns, CASE WHEN*/

WITH experiment_comparison AS (
    SELECT
        experiment_id,
        user_id,
        dataset_id,
        accuracy,
        experiment_date,

        LAG(accuracy) OVER (
            PARTITION BY user_id, dataset_id
            ORDER BY experiment_date, experiment_id
        ) AS previous_accuracy

    FROM experiments
)
SELECT
    experiment_id,
    user_id,
    dataset_id,
    accuracy,
    previous_accuracy,

    CASE
        WHEN previous_accuracy IS NULL
            THEN 'First Experiment'

        WHEN accuracy < previous_accuracy
            THEN 'Accuracy Decreased'

        ELSE 'No Regression'
    END AS regression_status

FROM experiment_comparison;

/*Build a Model Leaderboard.
Requirements:
- Average rating
- Error rate
- Average latency
- Min-Max Normalization
- Composite score
- Rank models
Concept: CTE, Min-Max Normalization, CASE WHEN, Window Functions, RANK()*/

WITH model_metrics AS (
    SELECT
        m.model_id,
        m.model_name,

        COALESCE(AVG(f.rating), 0) AS avg_rating,

        COALESCE(
            100.0 * SUM(
                CASE
                    WHEN a.status <> 'success' THEN 1
                    ELSE 0
                END
            ) / NULLIF(COUNT(a.request_id), 0),
            0
        ) AS error_rate,

        COALESCE(AVG(a.latency_ms), 0) AS avg_latency

    FROM models m
    LEFT JOIN api_requests a
        ON m.model_id = a.model_id
    LEFT JOIN feedback f
        ON a.request_id = f.request_id
    GROUP BY m.model_id, m.model_name
),
normalized AS (
    SELECT
        *,

        (avg_rating - MIN(avg_rating) OVER ())
        / NULLIF(
            MAX(avg_rating) OVER () -
            MIN(avg_rating) OVER (), 0
        ) AS rating_score,

        (error_rate - MIN(error_rate) OVER ())
        / NULLIF(
            MAX(error_rate) OVER () -
            MIN(error_rate) OVER (), 0
        ) AS error_score,

        (avg_latency - MIN(avg_latency) OVER ())
        / NULLIF(
            MAX(avg_latency) OVER () -
            MIN(avg_latency) OVER (), 0
        ) AS latency_score

    FROM model_metrics
),
composite AS (
    SELECT
        *,

        ROUND(
            (
                COALESCE(rating_score, 0) +
                (1 - COALESCE(error_score, 0)) +
                (1 - COALESCE(latency_score, 0))
            ) / 3,
            4
        ) AS composite_score

    FROM normalized
)
SELECT
    model_name,
    avg_rating,
    error_rate,
    avg_latency,
    composite_score,

    RANK() OVER (
        ORDER BY composite_score DESC
    ) AS model_rank

FROM composite;




 
 
 