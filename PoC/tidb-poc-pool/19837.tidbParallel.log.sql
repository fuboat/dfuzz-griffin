select  
  subq_1.c0 as c0, 
  ref_5.ttt as c1, 
  subq_0.c2 as c2, 
  ref_0.student_id2 as c3
from 
  students as ref_0
    inner join (select  
            ref_3.student_id4 as c0, 
            ref_1.student_id2 as c1, 
            ref_3.student_id4 as c2, 
            ref_3.student_id4 as c3, 
            ref_3.xxxxxxxx as c4
          from 
            students as ref_1
              left join students3 as ref_2
                left join students3 as ref_3
                on (ref_2.student_id4 = ref_3.student_id4 )
              on (ref_1.student_id = ref_2.student_id4 )
          where ((ref_2.student_id4 >=
-- 1741886670
 null) 
              or (ref_3.xxxxxxxx &
-- 335743980
 ref_3.ttt)) 
            and ((1<>1))) as subq_0
      right join (select  
              ref_4.student_id2 as c0
            from 
              students as ref_4
            where null MOD
-- 87562551
 null) as subq_1
        inner join students3 as ref_5
        on (ref_5.xxxxxxxx MOD
-- 919051904
 ref_5.xxxxxxxx)
      on (((subq_0.c0 &&
-- 3193828
 ref_5.ttt) 
            or (ref_5.ttt &
-- 1815368623
 ref_5.student_id4)) 
          and (ref_5.student_id4 <=
-- 782433444
 subq_0.c3))
    on (subq_1.c0 is not NULL)
where (ref_5.xxxxxxxx MOD
-- 919051904
 subq_0.c4) 
  or ((VALUES
-- 205433364
(
        subq_0.c3) &
-- 1920083750
 ref_5.xxxxxxxx) 
    and ((subq_1.c0 is not NULL) 
      and ((ref_5.ttt |
-- 1065225195
 ref_5.ttt) 
        and (subq_0.c4 !=
-- 176989207
 ref_5.ttt))))