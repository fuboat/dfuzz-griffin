WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id2 as c1
  from 
    students as ref_0
  where ref_0.student_id <=
-- 424238335
 ref_0.student_id), 

jennifer_1 AS (select  
    subq_0.c2 as c0, 
    LTRIM
-- 1369321801
(
      cast(subq_0.c0 as DOUBLE)) as c1, 
    62 as c2
  from 
    (select  
          case when (ref_1.student_id2 is not NULL) 
              and (EXISTS (
                select  
                    ref_2.student_id as c0, 
                    ref_2.student_id2 as c1, 
                    ref_1.student_id as c2, 
                    (select student_id from students)
                       as c3, 
                    (select student_id2 from students)
                       as c4
                  from 
                    students as ref_2
                  where (ref_2.student_id2 LIKE
-- 1102520059
 ref_2.student_id) 
                    and ((1=1)))) then ref_1.student_id else ref_1.student_id end
             as c0, 
          ref_1.student_id2 as c1, 
          ExtractValue
-- 485560280
(
            cast(ref_1.student_id as DOUBLE),
            cast((select student_id2 from students)
               as TEXT)) as c2
        from 
          students as ref_1
        where (ref_1.student_id =
-- 1649760492
 ref_1.student_id) 
          and (ref_1.student_id <=
-- 424238335
 (select student_id from students)
              )) as subq_0
  where case when (subq_0.c0 <
-- 1957747793
 subq_0.c0) 
        and (subq_0.c0 >
-- 1189641421
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
       !=
-- 1804289383
 subq_0.c0)
select  
    subq_1.c5 as c0, 
    (select student_id2 from students)
       as c1, 
    cast(coalesce(subq_1.c4,
      cast(null as DOUBLE)) as DOUBLE) as c2, 
    49 as c3, 
    subq_1.c7 as c4, 
    subq_1.c6 as c5, 
    (select student_id from students)
       as c6, 
    subq_1.c2 as c7
  from 
    (select  
          ref_6.c1 as c0, 
          ref_7.student_id2 as c1, 
          ref_7.student_id2 as c2, 
          ref_3.student_id2 as c3, 
          ref_4.student_id as c4, 
          ref_7.student_id2 as c5, 
          (select student_id2 from students)
             as c6, 
          ref_5.c1 as c7
        from 
          students as ref_3
                inner join students as ref_4
                on (ref_4.student_id <=
-- 424238335
 ref_4.student_id)
              inner join jennifer_0 as ref_5
              on (ref_5.c0 LIKE
-- 2044897763
 ref_5.c1)
            inner join jennifer_0 as ref_6
              inner join students as ref_7
                left join jennifer_1 as ref_8
                on (ref_8.c1 LIKE
-- 1102520059
 ref_7.student_id)
              on (ref_8.c1 LIKE
-- 2044897763
 ref_6.c0)
            on (ref_7.student_id >=
-- 1025202362
 ref_7.student_id)
        where ref_7.student_id2 is NULL) as subq_1
  where subq_1.c5 LIKE
-- 2044897763
 subq_1.c5
