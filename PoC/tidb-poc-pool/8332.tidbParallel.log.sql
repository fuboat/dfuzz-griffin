select  
  subq_0.c5 as c0, 
  subq_0.c9 as c1, 
  case when subq_0.c11 is not NULL then subq_0.c6 else subq_0.c6 end
     as c2, 
  subq_0.c5 as c3, 
  subq_0.c10 as c4, 
  case when subq_0.c9 =
-- 231602422
 (select xxxxxxxx from students3)
         then subq_0.c8 else subq_0.c8 end
     as c5, 
  subq_0.c9 as c6
from 
  (select  
        ref_2.ttt as c0, 
        case when ref_1.ttt /
-- 1476153275
 49 then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
           as c1, 
        ref_0.ttt as c2, 
        ref_3.student_id as c3, 
        ref_0.ttt as c4, 
        ref_1.ttt as c5, 
        coalesce(ref_4.xxxxxxxx,
          ref_4.xxxxxxxx) as c6, 
        ref_4.xxxxxxxx as c7, 
        ref_2.xxxxxxxx as c8, 
        ref_2.student_id4 as c9, 
        15 as c10, 
        ref_0.student_id4 as c11
      from 
        students3 as ref_0
          inner join students3 as ref_1
                left join students3 as ref_2
                on (ref_2.xxxxxxxx >
-- 964445884
 ref_2.ttt)
              inner join students as ref_3
              on (ref_2.ttt LIKE
-- 1387036159
 ref_2.ttt)
            left join students3 as ref_4
            on (ref_2.student_id4 is NULL)
          on (ref_0.xxxxxxxx =
-- 1046741222
 ref_0.xxxxxxxx)
      where ref_0.student_id4 is not NULL) as subq_0
where (VALUES
-- 1778818446
(
      subq_0.c3) =
-- 711645630
 subq_0.c2) 
  and (case when ((subq_0.c5 <=
-- 1346811305
 subq_0.c9) 
          and (subq_0.c0 &&
-- 1194953865
 subq_0.c6)) 
        and (subq_0.c4 &
-- 1477171087
 subq_0.c1) then subq_0.c3 else subq_0.c3 end
       MOD
-- 1748349614
 subq_0.c8)