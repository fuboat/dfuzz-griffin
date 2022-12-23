select  
  subq_0.c3 as c0, 
  65 as c1, 
  subq_0.c6 as c2, 
  subq_0.c0 as c3, 
  (select ttt from students3)
     as c4, 
  52 as c5, 
  84 as c6, 
  subq_0.c4 as c7, 
  subq_0.c4 as c8, 
  subq_0.c0 as c9, 
  case when subq_0.c5 >
-- 936679497
 94 then subq_0.c1 else subq_0.c1 end
     as c10
from 
  (select  
        ref_0.ttt as c0, 
        ref_0.ttt as c1, 
        ref_1.student_id as c2, 
        case when ref_0.ttt >=
-- 2025076898
 1 then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           as c3, 
        ref_0.ttt as c4, 
        ref_1.student_id2 as c5, 
        ref_1.student_id3 as c6, 
        ref_0.student_id4 as c7
      from 
        students3 as ref_0
          right join students as ref_1
          on (((1<>1)) 
              and (ref_0.ttt &&
-- 1227025100
 ref_0.xxxxxxxx))
      where VALUES
-- 2070742722
(
          ref_0.xxxxxxxx) <
-- 1926680635
 ref_0.xxxxxxxx) as subq_0
where EXISTS (
  select  
      subq_1.c3 as c0, 
      subq_0.c5 as c1
    from 
      (select  
                ref_2.student_id2 as c0, 
                subq_0.c1 as c1, 
                ref_2.student_id as c2, 
                ref_3.student_id2 as c3, 
                subq_0.c1 as c4, 
                subq_0.c3 as c5, 
                subq_0.c4 as c6, 
                ref_3.student_id2 as c7, 
                23 as c8, 
                subq_0.c6 as c9
              from 
                students as ref_2
                  inner join students as ref_3
                  on ((ref_3.student_id ^
-- 629582829
 subq_0.c5) 
                      or (subq_0.c3 |
-- 2075778678
 subq_0.c3))
              where subq_0.c3 is not NULL) as subq_1
          inner join (select  
                ref_4.student_id3 as c0
              from 
                students as ref_4
              where subq_0.c5 >
-- 1652682755
 subq_0.c3) as subq_2
          on (subq_1.c2 = subq_2.c0 )
        right join students as ref_5
        on (subq_0.c4 =
-- 37750445
 subq_0.c0)
    where subq_2.c0 is not NULL)