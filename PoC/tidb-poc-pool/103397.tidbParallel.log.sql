select  
  35 as c0, 
  case when subq_0.c5 is NULL then subq_0.c0 else subq_0.c0 end
     as c1, 
  nullif(subq_0.c5,
    subq_0.c5) as c2
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_5.ttt as c1, 
        nullif(ref_2.student_id,
          ref_4.student_id4) as c2, 
        ref_3.student_id4 as c3, 
        ref_4.ttt as c4, 
        ref_0.ttt as c5, 
        ref_4.student_id4 as c6, 
        ref_3.xxxxxxxx as c7, 
        ref_4.ttt as c8, 
        ref_4.ttt as c9, 
        ref_3.xxxxxxxx as c10, 
        ref_3.student_id4 as c11
      from 
        students3 as ref_0
          inner join students3 as ref_1
            right join students as ref_2
                right join students3 as ref_3
                on (ref_3.ttt XOR
-- 1025125849
 (select ttt from students3)
                      )
              left join students3 as ref_4
                left join students3 as ref_5
                on (ref_4.student_id4 = ref_5.student_id4 )
              on (ref_3.ttt = ref_5.ttt )
            on (ref_3.ttt ||
-- 151519934
 ref_4.ttt)
          on (ref_0.ttt &&
-- 402724286
 ref_5.xxxxxxxx)
      where VALUES
-- 1594643385
(
          ref_4.student_id4) ||
-- 409544918
 ref_5.xxxxxxxx) as subq_0
where (subq_0.c10 MOD
-- 1265204346
 subq_0.c0) 
  and (subq_0.c4 OR
-- 358532290
 subq_0.c1)