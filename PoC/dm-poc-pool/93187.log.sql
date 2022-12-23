WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when ((1=1)) 
              and (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_0.student_id as c1
                  from 
                    students as ref_1
                  where (ref_1.student_id is NULL) 
                    or ((EXISTS (
                        select  
                            ref_1.student_id2 as c0, 
                            ref_0.student_id as c1, 
                            15 as c2, 
                            ref_1.student_id2 as c3, 
                            ref_2.student_id as c4, 
                            ref_2.student_id as c5
                          from 
                            students as ref_2
                          where ref_0.student_id2 LIKE
-- 1040019884
 ref_0.student_id2)) 
                      and (ref_0.student_id LIKE
-- 1219068502
 ref_1.student_id2)))) then ref_0.student_id2 else ref_0.student_id2 end
             as c1
        from 
          students as ref_0
        where (ref_0.student_id LIKE
-- 205969915
 (select student_id from students)
              ) 
          and (ref_0.student_id2 LIKE
-- 1040019884
 cast(null as TEXT))) as subq_0
  where case when subq_0.c1 LIKE
-- 391761898
 RTRIM
-- 632736744
(
          cast(cast(nullif((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE) as DOUBLE)) then IFNULL
-- 511032285
(
        cast(cast(null as DOUBLE) as DOUBLE),
        cast(case when subq_0.c1 LIKE
-- 1040019884
 subq_0.c0 then REGEXP_INSTR
-- 431254839
(
            cast(subq_0.c1 as TEXT),
            cast(cast(null as DOUBLE) as DOUBLE)) else REGEXP_INSTR
-- 431254839
(
            cast(subq_0.c1 as TEXT),
            cast(cast(null as DOUBLE) as DOUBLE)) end
           as DOUBLE)) else IFNULL
-- 511032285
(
        cast(cast(null as DOUBLE) as DOUBLE),
        cast(case when subq_0.c1 LIKE
-- 1040019884
 subq_0.c0 then REGEXP_INSTR
-- 431254839
(
            cast(subq_0.c1 as TEXT),
            cast(cast(null as DOUBLE) as DOUBLE)) else REGEXP_INSTR
-- 431254839
(
            cast(subq_0.c1 as TEXT),
            cast(cast(null as DOUBLE) as DOUBLE)) end
           as DOUBLE)) end
       LIKE
-- 1219068502
 subq_0.c1)
select  
    (select student_id2 from students)
       as c0, 
    ref_3.c1 as c1, 
    UPPER
-- 1451839763
(
      cast(ref_3.c2 as TEXT)) as c2, 
    ref_3.c1 as c3, 
    ref_3.c2 as c4
  from 
    jennifer_0 as ref_3
  where ((1=1)) 
    or (EXISTS (
      select  
          (select student_id from students)
             as c0, 
          ref_3.c1 as c1, 
          ref_5.c0 as c2, 
          ref_5.c2 as c3
        from 
          students as ref_4
            inner join jennifer_0 as ref_5
            on (ref_4.student_id >=
-- 1566200927
 ref_4.student_id)
        where ref_4.student_id >
-- 1395989462
 ref_4.student_id))
