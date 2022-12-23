select  
  ref_0.xxxxxxxx as c0, 
  subq_0.c0 as c1, 
  subq_1.c0 as c2, 
  ref_0.student_id4 as c3, 
  89 as c4, 
  subq_1.c1 as c5, 
  coalesce(ref_1.ttt,
    null) as c6, 
  ref_3.ttt as c7, 
  ref_0.ttt as c8, 
  ref_3.student_id4 as c9, 
  ref_3.student_id4 as c10, 
  ref_1.student_id4 as c11, 
  case when (((subq_1.c0 !=
-- 223308246
 ref_1.student_id4) 
          or (ref_1.ttt MOD
-- 1012869366
 ref_3.xxxxxxxx)) 
        and ((subq_0.c0 is NULL) 
          or (ref_1.xxxxxxxx %
-- 716510225
 ref_3.xxxxxxxx))) 
      or ((ref_3.student_id4 AND
-- 1420219014
 ref_0.student_id4) 
        and ((1=1))) then ref_0.ttt else ref_0.ttt end
     as c12
from 
  students3 as ref_0
          left join students3 as ref_1
          on (EXISTS (
              select  
                  ref_0.student_id4 as c0, 
                  ref_0.ttt as c1, 
                  ref_2.student_id2 as c2
                from 
                  students as ref_2
                where (1<>1)))
        left join students3 as ref_3
        on (ref_1.student_id4 = ref_3.student_id4 )
      right join (select  
            ref_4.student_id2 as c0
          from 
            students as ref_4
          where null OR
-- 231320970
 (select xxxxxxxx from students3)
              ) as subq_0
      on ((1=1))
    left join (select  
          ref_5.ttt as c0, 
          ref_5.student_id4 as c1, 
          ref_5.student_id4 as c2, 
          ref_5.ttt as c3, 
          ref_5.student_id4 as c4, 
          ref_5.ttt as c5, 
          ref_5.xxxxxxxx as c6
        from 
          students3 as ref_5
        where ref_5.ttt ||
-- 243464950
 ref_5.ttt) as subq_1
    on (ref_1.xxxxxxxx MOD
-- 105152916
 ref_3.xxxxxxxx)
where ((case when (select xxxxxxxx from students3)
             >
-- 1959420995
 ref_0.student_id4 then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
         *
-- 1349247299
 VALUES
-- 1722104796
(
        ref_0.student_id4)) 
    or (ref_0.ttt MOD
-- 1012869366
 ref_0.xxxxxxxx)) 
  or (power
-- 2033410636
(
      subq_1.c2,
      ref_3.student_id4) >
-- 666164020
 ref_0.ttt)