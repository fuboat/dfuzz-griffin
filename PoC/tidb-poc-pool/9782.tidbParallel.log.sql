WITH 
jennifer_0 AS (select  
    coalesce(subq_0.c3,
      (select student_id from students)
        ) as c0, 
    case when subq_0.c9 XOR
-- 263281188
 (select ttt from students3)
           then subq_0.c9 else subq_0.c9 end
       as c1, 
    subq_0.c0 as c2, 
    (select student_id3 from students)
       as c3, 
    subq_0.c0 as c4, 
    subq_0.c8 as c5, 
    (select xxxxxxxx from students3)
       as c6, 
    subq_0.c7 as c7, 
    (select student_id from students)
       as c8, 
    subq_0.c6 as c9, 
    subq_0.c8 as c10
  from 
    (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id3 as c1, 
          ref_1.student_id as c2, 
          ref_0.student_id as c3, 
          ref_2.student_id3 as c4, 
          ref_0.student_id3 as c5, 
          ref_2.student_id as c6, 
          ref_0.student_id3 as c7, 
          ref_2.student_id3 as c8, 
          ref_1.student_id2 as c9
        from 
          students as ref_0
            right join students as ref_1
              right join students as ref_2
              on (null *
-- 1807181353
 ref_2.student_id)
            on (ref_2.student_id2 !=
-- 493902918
 (select ttt from students3)
                  )
        where null MOD
-- 1274307021
 ref_1.student_id) as subq_0
  where (1=1)), 

jennifer_1 AS (select  
    subq_2.c2 as c0
  from 
    (select  
          subq_1.c3 as c0, 
          subq_1.c3 as c1, 
          subq_1.c0 as c2
        from 
          (select  
                ref_3.ttt as c0, 
                ref_3.xxxxxxxx as c1, 
                ref_3.student_id4 as c2, 
                ref_3.ttt as c3
              from 
                students3 as ref_3
              where ref_3.ttt is not NULL) as subq_1
        where (subq_1.c0 is NULL) 
          and (subq_1.c0 <
-- 884211519
 subq_1.c2)) as subq_2
  where (select student_id from students)
       XOR
-- 263281188
 subq_2.c1)
select  
    ref_4.c6 as c0, 
    ref_4.c7 as c1, 
    ref_4.c1 as c2, 
    case when ref_4.c10 is NULL then ref_4.c3 else ref_4.c3 end
       as c3, 
    ref_4.c1 as c4, 
    INET6_ATON
-- 1652191652
(
      (select ttt from students3)
        ) as c5, 
    ref_4.c7 as c6, 
    ref_4.c6 as c7, 
    ref_4.c3 as c8, 
    ref_4.c8 as c9, 
    ref_4.c8 as c10
  from 
    jennifer_0 as ref_4
  where ((1=1)) 
    and ((ref_4.c7 <>
-- 1570784101
 nullif(VALUES
-- 1574208074
(
            ref_4.c6),
          case when (1=1) then null else null end
            )) 
      and (YEARWEEK
-- 61636745
(
          ref_4.c5) LIKE
-- 904402852
 ref_4.c8))
