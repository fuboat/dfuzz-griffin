select  
  ref_9.student_id2 as c0, 
  subq_3.c0 as c1, 
  ref_7.ttt as c2, 
  subq_0.c0 as c3, 
  subq_2.c3 as c4, 
  ref_9.student_id3 as c5, 
  subq_3.c0 as c6, 
  nullif(subq_1.c2,
    ref_3.student_id3) as c7
from 
  (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id3 as c4
          from 
            students as ref_0
          where null %
-- 212081925
 ref_0.student_id3) as subq_0
      left join (select  
            ref_1.student_id as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id2 as c2
          from 
            students as ref_1
          where (((select ttt from students3)
                   &&
-- 175453149
 (select ttt from students3)
                  ) 
              or (null ^
-- 404765852
 null)) 
            and ((select ttt from students3)
                 ^
-- 1460097567
 null)) as subq_1
      on (((null %
-- 829056151
 subq_0.c1) 
            or (subq_1.c1 is NULL)) 
          and ((select xxxxxxxx from students3)
               =
-- 2126558185
 subq_0.c4))
    left join (select  
              ref_2.student_id2 as c0, 
              19 as c1, 
              ref_2.student_id2 as c2, 
              ref_2.student_id as c3, 
              ref_2.student_id as c4
            from 
              students as ref_2
            where null >
-- 1503075218
 (select ttt from students3)
                ) as subq_2
        right join students as ref_3
        on (subq_2.c3 <>
-- 177459948
 (select ttt from students3)
              )
      right join (select  
                ref_4.student_id as c0
              from 
                students as ref_4
              where ref_4.student_id2 is NULL) as subq_3
          inner join students3 as ref_5
            inner join students3 as ref_6
              left join students3 as ref_7
              on ((1=1))
            on (EXISTS (
                select  
                    ref_7.ttt as c0, 
                    ref_5.ttt as c1, 
                    ref_6.ttt as c2, 
                    ref_7.student_id4 as c3
                  from 
                    students as ref_8
                  where (1<>1)))
          on ((select xxxxxxxx from students3)
                 %
-- 585429566
 ref_7.xxxxxxxx)
        inner join students as ref_9
        on (ref_5.student_id4 = ref_9.student_id )
      on ((1=1))
    on (ref_6.ttt AND
-- 1872469679
 (select xxxxxxxx from students3)
          )
where subq_0.c4 !=
-- 1539114462
 VALUES
-- 895747335
(
    ref_5.ttt)