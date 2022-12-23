select  
  subq_0.c1 as c0, 
  ref_5.student_id2 as c1, 
  ref_4.student_id2 as c2, 
  ref_1.student_id2 as c3
from 
  students as ref_0
        inner join students as ref_1
        on (null |
-- 151519934
 (select ttt from students3)
              )
      left join students as ref_2
      on (ref_1.student_id is NULL)
    left join students as ref_3
        left join students as ref_4
        on (((select xxxxxxxx from students3)
                 &&
-- 1572276965
 ref_4.student_id) 
            or ((ref_3.student_id3 is NULL) 
              or ((select xxxxxxxx from students3)
                   XOR
-- 410228794
 (select xxxxxxxx from students3)
                  )))
      left join students as ref_5
        left join (select  
              ref_6.ttt as c0, 
              ref_6.student_id4 as c1
            from 
              students3 as ref_6
            where ref_6.student_id4 MOD
-- 696947386
 ref_6.xxxxxxxx) as subq_0
        on (null >=
-- 624549797
 ref_5.student_id2)
      on (subq_0.c0 !=
-- 1957747793
 coalesce(ref_3.student_id2,
            subq_0.c1))
    on (((ref_2.student_id2 >
-- 1548348142
 null) 
          and ((1=1))) 
        or (((select xxxxxxxx from students3)
               *
-- 155324914
 ref_4.student_id2) 
          or (subq_0.c0 <
-- 2086206725
 null)))
where (select xxxxxxxx from students3)
     *
-- 387346491
 COALESCE
-- 245240853
(
    ref_4.student_id3,
    VALUES
-- 1517358825
(
      ref_1.student_id2))