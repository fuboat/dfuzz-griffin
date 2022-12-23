WITH 
jennifer_0 AS (select  
    ref_2.student_id as c0
  from 
    (select  
              ref_0.xxxxxxxx as c0, 
              ref_0.ttt as c1, 
              ref_0.student_id4 as c2, 
              ref_0.ttt as c3, 
              ref_0.student_id4 as c4, 
              ref_0.student_id4 as c5, 
              ref_0.student_id4 as c6, 
              ref_0.student_id4 as c7, 
              ref_0.student_id4 as c8
            from 
              students3 as ref_0
            where EXISTS (
              select  
                  ref_1.student_id3 as c0, 
                  ref_1.student_id3 as c1
                from 
                  students as ref_1
                where ref_1.student_id2 &&
-- 121778443
 ref_1.student_id2)) as subq_0
        right join students as ref_2
        on (ref_2.student_id2 |
-- 827357954
 subq_0.c7)
      left join students as ref_3
        left join students3 as ref_4
        on (ref_3.student_id2 |
-- 827357954
 32)
      on ((ref_3.student_id2 is NULL) 
          and (subq_0.c0 <=
-- 2087194340
 subq_0.c0))
  where ref_4.xxxxxxxx >=
-- 1818137595
 subq_0.c0), 

jennifer_1 AS (select  
    ref_5.student_id2 as c0, 
    subq_2.c0 as c1, 
    1 as c2
  from 
    students as ref_5
          inner join (select  
                ref_6.student_id2 as c0, 
                ref_6.student_id as c1, 
                ref_6.student_id2 as c2
              from 
                students as ref_6
              where null MOD
-- 52397399
 ref_6.student_id3) as subq_1
          on (20 &
-- 1404030141
 subq_1.c1)
        left join students3 as ref_7
          left join students as ref_8
          on (ref_7.student_id4 ^
-- 71165681
 ref_7.ttt)
        on (ref_5.student_id |
-- 2092917919
 (select xxxxxxxx from students3)
              )
      left join (select  
            ref_9.student_id4 as c0
          from 
            students3 as ref_9
          where (1=1)) as subq_2
      on (((1=1)) 
          and (ref_8.student_id2 is NULL))
  where ref_5.student_id2 /
-- 1124366589
 ref_7.ttt)
select  
    ref_10.c1 as c0, 
    (select student_id3 from students)
       as c1, 
    ref_10.c1 as c2, 
    ref_10.c2 as c3, 
    ref_10.c1 as c4, 
    ref_10.c0 as c5, 
    ref_10.c2 as c6, 
    ref_10.c1 as c7
  from 
    jennifer_1 as ref_10
  where case when case when (1=1) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           ^
-- 1576581320
 ref_10.c1 then ATAN2
-- 973939583
(
        VALUES
-- 777524429
(
          ref_10.c2),
        ref_10.c2) else ATAN2
-- 973939583
(
        VALUES
-- 777524429
(
          ref_10.c2),
        ref_10.c2) end
       /
-- 1610885833
 null
