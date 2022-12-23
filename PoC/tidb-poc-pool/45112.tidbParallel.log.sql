select  
  ref_5.ttt as c0, 
  ref_4.student_id3 as c1, 
  ref_4.student_id as c2, 
  ref_4.student_id2 as c3, 
  atan
-- 888445998
(
    subq_1.c5,
    subq_0.c0) as c4
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_1.xxxxxxxx as c1
        from 
          students3 as ref_0
            left join students3 as ref_1
              inner join students3 as ref_2
              on (ref_2.student_id4 ||
-- 973130968
 ref_2.student_id4)
            on ((1<>1))
        where (1=1)) as subq_0
    left join students as ref_3
      inner join students as ref_4
          left join students3 as ref_5
          on ((select ttt from students3)
                 AND
-- 1343300599
 ref_5.xxxxxxxx)
        inner join (select  
                ref_6.student_id2 as c0, 
                ref_6.student_id3 as c1, 
                ref_6.student_id2 as c2, 
                ref_6.student_id3 as c3, 
                ref_6.student_id2 as c4, 
                (select xxxxxxxx from students3)
                   as c5, 
                ref_6.student_id3 as c6, 
                ref_6.student_id as c7, 
                ref_6.student_id as c8, 
                ref_6.student_id3 as c9
              from 
                students as ref_6
              where ref_6.student_id is NULL) as subq_1
          right join students as ref_7
          on (((1=1)) 
              and (EXISTS (
                select  
                    subq_1.c7 as c0, 
                    subq_1.c2 as c1, 
                    ref_7.student_id as c2, 
                    subq_1.c7 as c3, 
                    ref_8.student_id4 as c4, 
                    ref_8.xxxxxxxx as c5, 
                    subq_1.c4 as c6, 
                    subq_1.c3 as c7, 
                    ref_7.student_id3 as c8
                  from 
                    students3 as ref_8
                  where ref_8.ttt >
-- 1799419879
 ref_8.ttt)))
        on ((1<>1))
      on (ref_3.student_id2 |
-- 1287256880
 subq_1.c5)
    on ((subq_1.c3 /
-- 1653567869
 ref_5.ttt) 
        or ((subq_0.c0 OR
-- 1443908254
 subq_1.c9) 
          or ((select xxxxxxxx from students3)
               <
-- 1749024605
 ref_5.ttt)))
where EXISTS (
  select  
      ref_7.student_id3 as c0, 
      ref_5.ttt as c1, 
      subq_2.c1 as c2, 
      ref_3.student_id as c3
    from 
      (select  
            subq_0.c0 as c0, 
            ref_5.ttt as c1, 
            ref_3.student_id2 as c2, 
            ref_4.student_id as c3
          from 
            students as ref_9
          where EXISTS (
            select  
                ref_10.student_id2 as c0, 
                ref_9.student_id3 as c1, 
                ref_3.student_id2 as c2, 
                ref_3.student_id3 as c3, 
                ref_7.student_id3 as c4, 
                ref_4.student_id3 as c5, 
                ref_4.student_id2 as c6, 
                ref_5.xxxxxxxx as c7, 
                subq_0.c1 as c8, 
                ref_5.xxxxxxxx as c9, 
                ref_9.student_id3 as c10, 
                subq_1.c9 as c11, 
                subq_1.c7 as c12, 
                subq_0.c1 as c13, 
                (select xxxxxxxx from students3)
                   as c14, 
                ref_7.student_id3 as c15, 
                subq_0.c0 as c16, 
                ref_10.student_id3 as c17
              from 
                students as ref_10
              where EXISTS (
                select  
                    subq_0.c1 as c0
                  from 
                    students3 as ref_11
                  where (1=1)))) as subq_2
    where (subq_2.c1 is not NULL) 
      or ((VALUES
-- 915427417
(
            subq_2.c1) is NULL) 
        and ((ref_5.ttt !=
-- 1431016449
 subq_2.c1) 
          or ((1=1)))))