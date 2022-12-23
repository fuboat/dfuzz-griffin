select  
  case when (EXISTS (
        select  
            subq_1.c0 as c0, 
            subq_1.c0 as c1, 
            ref_3.ttt as c2, 
            (select student_id2 from students)
               as c3, 
            subq_1.c2 as c4, 
            ref_3.student_id4 as c5, 
            subq_0.c0 as c6, 
            ref_3.ttt as c7
          from 
            students3 as ref_3
          where subq_1.c2 is NULL)) 
      and (subq_1.c0 XOR
-- 2081279588
 nullif(subq_1.c0,
          subq_1.c0)) then subq_1.c0 else subq_1.c0 end
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  PERIOD_DIFF
-- 405901609
(
    subq_1.c2,
    subq_1.c1) as c3, 
  subq_1.c2 as c4, 
  case when subq_1.c0 &&
-- 2116497351
 null then subq_1.c1 else subq_1.c1 end
     as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7
from 
  (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
            right join students as ref_1
            on (null *
-- 988705359
 null)
        where ref_1.student_id3 is NULL) as subq_0
    left join (select  
          ref_2.ttt as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_2.student_id4 as c2
        from 
          students3 as ref_2
        where ref_2.xxxxxxxx ^
-- 841142280
 ref_2.student_id4) as subq_1
    on (subq_0.c0 <>
-- 158707568
 VALUES
-- 568253617
(
          subq_1.c0))
where subq_1.c2 *
-- 1843034329
 subq_1.c0