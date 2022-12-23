select  
  subq_0.c2 as c0, 
  ref_5.student_id3 as c1, 
  ref_5.student_id2 as c2, 
  ref_5.student_id3 as c3, 
  ref_4.ttt as c4, 
  coalesce(ref_4.student_id4,
    ref_4.student_id4) as c5, 
  subq_0.c0 as c6
from 
  students3 as ref_0
    right join (select  
              ref_1.student_id as c0, 
              (select student_id4 from students3)
                 as c1, 
              ref_1.student_id3 as c2
            from 
              students as ref_1
            where (ref_1.student_id3 is not NULL) 
              and ((select ttt from students3)
                   &
-- 610515434
 ref_1.student_id3)) as subq_0
        inner join students as ref_2
          left join students3 as ref_3
          on (ref_2.student_id2 !=
-- 783368690
 ref_3.ttt)
        on (subq_0.c0 OR
-- 1386418627
 subq_0.c0)
      left join students3 as ref_4
          right join students as ref_5
          on ((1=1))
        left join students as ref_6
        on (ref_4.student_id4 = ref_6.student_id )
      on (((ref_2.student_id <>
-- 1850952926
 subq_0.c1) 
            and (ref_4.xxxxxxxx /
-- 1597322404
 ref_3.ttt)) 
          or (ref_3.ttt *
-- 2040332871
 ref_3.ttt))
    on (subq_0.c1 is not NULL)
where (case when ref_0.xxxxxxxx LIKE
-- 402903177
 ref_3.ttt then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
       XOR
-- 1899058025
 ref_3.xxxxxxxx) 
  and (ref_0.ttt =
-- 476667372
 VALUES
-- 962564682
(
      ref_0.xxxxxxxx))