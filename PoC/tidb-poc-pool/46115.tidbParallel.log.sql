select  
  subq_0.c0 as c0, 
  ref_2.student_id as c1, 
  subq_0.c0 as c2
from 
  (select  
            46 as c0
          from 
            students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.xxxxxxxx OR
-- 1970811849
 ref_0.xxxxxxxx)
          where ref_1.student_id4 *
-- 1371866799
 ref_1.student_id4) as subq_0
      left join students as ref_2
          right join students as ref_3
          on (ref_2.student_id2 = ref_3.student_id )
        inner join students3 as ref_4
        on (ref_4.ttt =
-- 1959405922
 ref_2.student_id)
      on ((ref_4.ttt <>
-- 921237783
 ref_4.xxxxxxxx) 
          or (ref_2.student_id =
-- 1488677146
 ref_2.student_id))
    left join (select  
          ref_5.student_id4 as c0, 
          ref_5.student_id4 as c1, 
          ref_5.ttt as c2, 
          ref_5.ttt as c3, 
          ref_5.student_id4 as c4, 
          ref_5.student_id4 as c5, 
          ref_5.student_id4 as c6, 
          ref_5.ttt as c7, 
          ref_5.student_id4 as c8
        from 
          students3 as ref_5
        where ref_5.xxxxxxxx ||
-- 853015096
 ref_5.ttt) as subq_1
    on (ref_4.xxxxxxxx XOR
-- 1438730474
 subq_1.c8)
where subq_1.c6 AND
-- 486890917
 case when VALUES
-- 257051990
(
        subq_1.c2) MOD
-- 847022408
 ref_2.student_id2 then ref_4.ttt else ref_4.ttt end
    