select  
  subq_0.c0 as c0, 
  (select xxxxxxxx from students3)
     as c1, 
  WEEKOFYEAR
-- 1304306054
(
    (select ttt from students3)
      ) as c2
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_4.student_id2 as c1, 
        ref_3.xxxxxxxx as c2, 
        ref_4.student_id as c3, 
        ref_2.student_id2 as c4
      from 
        students3 as ref_0
            right join students3 as ref_1
              left join students as ref_2
                  right join students3 as ref_3
                  on ((ref_3.ttt &&
-- 2097283682
 ref_2.student_id) 
                      or (ref_3.xxxxxxxx &
-- 529603763
 ref_3.ttt))
                left join students as ref_4
                on (ref_3.xxxxxxxx |
-- 1195141128
 ref_2.student_id)
              on ((1<>1))
            on (ref_0.student_id4 = ref_2.student_id )
          right join students3 as ref_5
          on ((1=1))
      where ref_4.student_id ^
-- 1896973031
 ref_3.ttt) as subq_0
where VALUES
-- 50286202
(
    subq_0.c2) MOD
-- 813901880
 subq_0.c1