select  
  subq_0.c0 as c0, 
  11 as c1, 
  subq_0.c0 as c2, 
  subq_0.c10 as c3, 
  subq_0.c0 as c4, 
  subq_0.c2 as c5, 
  JSON_REMOVE
-- 1099358641
(
    subq_0.c4,
    subq_0.c0) as c6
from 
  (select  
        ref_0.ttt as c0, 
        ref_0.student_id4 as c1, 
        87 as c2, 
        ref_2.student_id4 as c3, 
        ref_1.xxxxxxxx as c4, 
        ref_4.student_id3 as c5, 
        ref_4.student_id as c6, 
        ref_1.student_id4 as c7, 
        ref_0.student_id4 as c8, 
        ref_4.student_id3 as c9, 
        ref_0.student_id4 as c10, 
        ref_0.ttt as c11
      from 
        students3 as ref_0
          left join students3 as ref_1
            left join students3 as ref_2
                left join students3 as ref_3
                on (ref_2.student_id4 = ref_3.student_id4 )
              left join students as ref_4
              on (ref_3.xxxxxxxx ||
-- 1269400346
 ref_4.student_id)
            on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
          on (ref_0.student_id4 = ref_2.student_id4 )
      where ref_1.ttt &
-- 1477171087
 ref_3.xxxxxxxx) as subq_0
where (((subq_0.c10 =
-- 555996658
 subq_0.c6) 
      or (subq_0.c4 &
-- 1984210012
 null)) 
    or (subq_0.c6 ||
-- 1500474762
 VALUES
-- 1261227241
(
        subq_0.c2))) 
  and (subq_0.c0 /
-- 1760281936
 case when ((((subq_0.c4 &&
-- 1572276965
 subq_0.c8) 
              or (subq_0.c2 %
-- 149798315
 subq_0.c0)) 
            or (subq_0.c4 |
-- 937558955
 subq_0.c4)) 
          or ((1=1))) 
        and ((1=1)) then subq_0.c11 else subq_0.c11 end
      )