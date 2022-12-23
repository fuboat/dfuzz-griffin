WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    ref_0.student_id2 as c1, 
    ref_0.student_id2 as c2, 
    ref_0.student_id as c3
  from 
    students as ref_0
      inner join (select  
            ref_1.student_id2 as c0
          from 
            students as ref_1
          where ref_1.student_id =
-- 651447011
 ref_1.student_id) as subq_0
      on (ref_0.student_id MOD
-- 789837113
 ref_0.student_id)
  where (1=1)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9
  from 
    (select  
          case when EXISTS (
              select  
                  ref_4.student_id as c0, 
                  ref_3.student_id as c1, 
                  ref_4.student_id as c2, 
                  ref_4.student_id as c3, 
                  ref_3.student_id2 as c4
                from 
                  students as ref_4
                where ref_2.student_id LIKE
-- 1105057151
 ref_4.student_id) then ref_3.student_id else ref_3.student_id end
             as c0
        from 
          students as ref_2
            right join students as ref_3
            on (ref_3.student_id ==
-- 930077081
 ref_2.student_id)
        where ref_3.student_id2 is not NULL) as subq_1
  where ((subq_1.c0 ==
-- 930077081
 SEC_TO_TIME
-- 2124748908
(
          cast(subq_1.c0 as DOUBLE))) 
      or (subq_1.c0 !=
-- 1733919236
 subq_1.c0)) 
    or (cast(coalesce(subq_1.c0,
        (select student_id from students)
          ) as DOUBLE) is NULL))
select  
    subq_2.c3 as c0, 
    ref_7.student_id as c1, 
    ref_7.student_id2 as c2, 
    ref_5.c9 as c3, 
    case when ref_5.c5 LIKE
-- 1105057151
 cast(null as DOUBLE) then ref_7.student_id else ref_7.student_id end
       as c4, 
    ref_7.student_id as c5, 
    ref_5.c9 as c6, 
    ref_7.student_id as c7, 
    ref_5.c8 as c8, 
    ref_5.c4 as c9, 
    ref_5.c4 as c10, 
    ref_7.student_id2 as c11, 
    ref_5.c4 as c12, 
    (select student_id from students)
       as c13
  from 
    jennifer_1 as ref_5
      right join (select  
              ref_6.c2 as c0, 
              ref_6.c5 as c1, 
              ref_6.c5 as c2, 
              ref_6.c5 as c3
            from 
              jennifer_1 as ref_6
            where ref_6.c4 LIKE
-- 1105057151
 ref_6.c1) as subq_2
        inner join students as ref_7
        on (subq_2.c3 = ref_7.student_id )
      on (ref_7.student_id2 is not NULL)
  where ref_5.c4 !=
-- 1733919236
 ref_5.c0
