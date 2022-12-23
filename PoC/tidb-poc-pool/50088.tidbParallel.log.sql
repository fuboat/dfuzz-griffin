WITH 
jennifer_0 AS (select  
    22 as c0, 
    subq_1.c0 as c1, 
    subq_0.c0 as c2, 
    subq_1.c6 as c3, 
    subq_0.c2 as c4, 
    subq_1.c5 as c5
  from 
    (select  
            ref_0.student_id as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id as c2
          from 
            students as ref_0
              inner join students3 as ref_1
              on ((ref_0.student_id3 is not NULL) 
                  and (ref_1.student_id4 is not NULL))
          where ref_1.ttt LIKE
-- 828388027
 ref_1.ttt) as subq_0
      right join (select  
            ref_2.student_id3 as c0, 
            ref_2.student_id as c1, 
            ref_2.student_id2 as c2, 
            ref_2.student_id as c3, 
            ref_2.student_id as c4, 
            ref_2.student_id2 as c5, 
            ref_2.student_id as c6, 
            ref_2.student_id as c7, 
            ref_2.student_id as c8
          from 
            students as ref_2
          where ref_2.student_id2 is NULL) as subq_1
      on (((select ttt from students3)
               is NULL) 
          and ((1=1)))
  where (select ttt from students3)
       |
-- 1210359231
 subq_1.c2), 

jennifer_1 AS (select  
    subq_3.c0 as c0, 
    subq_2.c0 as c1, 
    62 as c2
  from 
    (select  
            ref_3.xxxxxxxx as c0, 
            ref_3.ttt as c1, 
            ref_3.student_id4 as c2, 
            ref_3.xxxxxxxx as c3, 
            (select ttt from students3)
               as c4
          from 
            students3 as ref_3
          where ((select ttt from students3)
                 &
-- 760313750
 ref_3.xxxxxxxx) 
            and (ref_3.ttt is NULL)) as subq_2
      inner join (select  
            ref_4.student_id3 as c0, 
            ref_4.student_id as c1
          from 
            students as ref_4
          where (select xxxxxxxx from students3)
               /
-- 1875335928
 (select ttt from students3)
              ) as subq_3
      on ((select student_id4 from students3)
             XOR
-- 37487770
 (select ttt from students3)
            )
  where (subq_2.c1 >
-- 619054081
 subq_2.c4) 
    or (subq_2.c3 <>
-- 1176911340
 subq_2.c4))
select  
    ref_5.student_id2 as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    ref_7.student_id as c2
  from 
    students as ref_5
      inner join (select  
              ref_6.student_id4 as c0, 
              ref_6.ttt as c1, 
              ref_6.ttt as c2, 
              66 as c3, 
              ref_6.ttt as c4, 
              82 as c5
            from 
              students3 as ref_6
            where ref_6.xxxxxxxx <>
-- 1176911340
 ref_6.ttt) as subq_4
        right join students as ref_7
        on ((select xxxxxxxx from students3)
               >
-- 1927495994
 subq_4.c5)
      on (subq_4.c1 ||
-- 378469911
 ref_7.student_id3)
  where VALUES
-- 782630773
(
      ref_5.student_id3) LIKE
-- 136495343
 case when subq_4.c2 MOD
-- 1841585795
 null then null else null end
      
