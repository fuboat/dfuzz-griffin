select  
  subq_0.c2 as c0, 
  case when (select xxxxxxxx from students3)
         AND
-- 1193016508
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
     as c1, 
  (select student_id from students)
     as c2, 
  ADDTIME
-- 1080601369
(
    (select xxxxxxxx from students3)
      ,
    coalesce(subq_0.c2,
      subq_0.c3)) as c3, 
  subq_0.c0 as c4, 
  subq_0.c3 as c5, 
  subq_0.c3 as c6, 
  case when subq_0.c0 >=
-- 326737858
 subq_0.c2 then subq_0.c2 else subq_0.c2 end
     as c7, 
  subq_0.c3 as c8, 
  subq_0.c2 as c9, 
  subq_0.c1 as c10, 
  subq_0.c1 as c11, 
  subq_0.c3 as c12, 
  subq_0.c1 as c13, 
  (select ttt from students3)
     as c14, 
  subq_0.c3 as c15, 
  subq_0.c3 as c16, 
  subq_0.c2 as c17
from 
  (select  
        ref_3.ttt as c0, 
        ref_2.student_id3 as c1, 
        ref_1.student_id2 as c2, 
        ref_2.student_id as c3
      from 
        students as ref_0
          left join students as ref_1
                left join students as ref_2
                on ((select ttt from students3)
                       &
-- 72844023
 null)
              left join students3 as ref_3
              on (ref_3.xxxxxxxx >
-- 1367499174
 ref_3.ttt)
            left join students as ref_4
            on (ref_1.student_id2 = ref_4.student_id )
          on ((1=1))
      where ref_3.ttt <>
-- 15108054
 VALUES
-- 596764662
(
          ref_3.ttt)) as subq_0
where (subq_0.c0 is NULL) 
  and (subq_0.c1 XOR
-- 1170383740
 subq_0.c2)