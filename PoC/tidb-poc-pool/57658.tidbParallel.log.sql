select  
  ref_0.xxxxxxxx as c0, 
  subq_0.c0 as c1, 
  ref_0.ttt as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  subq_1.c0 as c5, 
  subq_2.c3 as c6, 
  ref_5.student_id as c7, 
  (select xxxxxxxx from students3)
     as c8
from 
  students3 as ref_0
        left join students as ref_1
        on (((1=1)) 
            and ((1=1)))
      inner join (select  
              ref_2.student_id as c0, 
              ref_2.student_id2 as c1, 
              ref_2.student_id2 as c2, 
              ref_2.student_id as c3
            from 
              students as ref_2
            where ((select xxxxxxxx from students3)
                   LIKE
-- 1722060049
 (select ttt from students3)
                  ) 
              or (95 is not NULL)) as subq_0
        right join students3 as ref_3
        on ((ref_3.student_id4 is not NULL) 
            or ((ref_3.xxxxxxxx is NULL) 
              or (ref_3.ttt !=
-- 1804289383
 (select ttt from students3)
                  )))
      on (ref_3.ttt MOD
-- 655495367
 ref_0.ttt)
    inner join (select  
              ref_4.ttt as c0
            from 
              students3 as ref_4
            where ref_4.xxxxxxxx |
-- 1338299904
 ref_4.student_id4) as subq_1
        right join students as ref_5
        on (subq_1.c0 /
-- 1960709859
 ref_5.student_id3)
      inner join (select  
            ref_6.student_id as c0, 
            ref_6.student_id3 as c1, 
            46 as c2, 
            ref_6.student_id2 as c3, 
            ref_6.student_id2 as c4, 
            ref_6.student_id3 as c5
          from 
            students as ref_6
          where (select ttt from students3)
               >=
-- 1411154259
 (select xxxxxxxx from students3)
              ) as subq_2
      on (JSON_OBJECT
-- 841365914
(
            subq_2.c2,
            subq_2.c4) ||
-- 1502781486
 (select xxxxxxxx from students3)
            )
    on (subq_0.c0 <>
-- 2025187190
 VALUES
-- 893920964
(
          subq_0.c1))
where subq_1.c0 MOD
-- 1887658390
 ref_3.xxxxxxxx