--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte1 as (
SELECT "day_1_zone", "day_2_zone", "day_3_zone", "day_1_designation", "day_1_employee_id", "day_2_designation", "day_2_employee_id", "day_3_designation", "day_3_employee_id", "day_1_participant_name", "day_2_mentor_teacher_name", "day_3_mentor_teacher_name", "relevance_score_day_1_out_of_4", "relevance_score_day_2_out_of_4", "relevance_score_day_3_out_of_4", "day_1_how_relevant_was_the_session_s_content_", "day_2_q_3_how_was_the_knowledge_and_preparedness_of_the_facilit", "day_3_q_3_how_was_the_knowledge_and_preparedness_of_the_facilit"
FROM {{ source('staging', 'MT_Training_Feedback__2024_25_') }}
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1