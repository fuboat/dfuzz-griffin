WITH 
jennifer_0 AS (select  
    (select student_id2 from students)
       as c0, 
    subq_0.c1 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c1 as c4, 
    subq_0.c1 as c5, 
    subq_0.c1 as c6, 
    subq_0.c1 as c7, 
    subq_0.c1 as c8, 
    subq_0.c0 as c9, 
    subq_0.c0 as c10, 
    subq_0.c0 as c11, 
    subq_0.c0 as c12, 
    subq_0.c0 as c13, 
    subq_0.c1 as c14
  from 
    (select  
          (select student_id from students)
             as c0, 
          ref_0.student_id as c1
        from 
          students as ref_0
            inner join students as ref_1
            on ((ref_0.student_id2 is not NULL) 
                and ((1<>1)))
        where (1<>1)) as subq_0
  where (subq_0.c0 =
-- 337453826
 IFNULL
-- 1543324176
(
        cast(subq_0.c0 as DOUBLE),
        cast((select student_id2 from students)
           as TEXT))) 
    and (case when subq_0.c0 <
-- 672655340
 case when cast(null as TEXT) LIKE
-- 847228023
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
             then subq_0.c1 else subq_0.c1 end
         =
-- 337453826
 subq_0.c0)), 

jennifer_1 AS (select  
    subq_1.c6 as c0
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id2 as c4, 
          ref_2.student_id2 as c5, 
          cast(coalesce(ref_2.student_id2,
            cast(null as TEXT)) as TEXT) as c6, 
          case when (ref_2.student_id LIKE
-- 410409117
 ref_2.student_id2) 
              and (EXISTS (
                select  
                    ref_2.student_id2 as c0, 
                    ref_2.student_id as c1, 
                    ref_3.student_id2 as c2, 
                    ref_2.student_id as c3, 
                    (select student_id2 from students)
                       as c4, 
                    ref_2.student_id as c5, 
                    ref_2.student_id as c6
                  from 
                    students as ref_3
                  where ((ref_3.student_id <=
-- 1900553541
 ref_3.student_id) 
                      and (ref_3.student_id LIKE
-- 1941690360
 ref_3.student_id)) 
                    or ((ref_3.student_id <=
-- 1900553541
 ref_3.student_id) 
                      and (ref_3.student_id LIKE
-- 410409117
 ref_2.student_id2)))) then ref_2.student_id else ref_2.student_id end
             as c7, 
          case when ref_2.student_id2 is NULL then ref_2.student_id else ref_2.student_id end
             as c8, 
          ref_2.student_id as c9, 
          ref_2.student_id2 as c10, 
          ref_2.student_id2 as c11, 
          ref_2.student_id as c12, 
          ref_2.student_id2 as c13, 
          ref_2.student_id2 as c14, 
          ref_2.student_id2 as c15
        from 
          students as ref_2
        where ref_2.student_id LIKE
-- 410409117
 ref_2.student_id2) as subq_1
  where case when subq_1.c3 is NULL then subq_1.c7 else subq_1.c7 end
       MOD
-- 1866000081
 subq_1.c7)
select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    LTRIM
-- 1434433518
(
      cast(subq_2.c0 as TEXT),
      cast(subq_2.c0 as TEXT)) as c2, 
    subq_2.c0 as c3, 
    subq_2.c0 as c4
  from 
    (select  
          ref_4.c0 as c0
        from 
          jennifer_1 as ref_4
            left join jennifer_1 as ref_5
            on ((select student_id from students)
                   ==
-- 1081174232
 (select student_id from students)
                  )
        where ref_4.c0 is not NULL) as subq_2
  where (1<>1)
