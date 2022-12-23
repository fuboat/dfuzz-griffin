select  
  subq_1.c2 as c0, 
  case when null <>
-- 707900973
 subq_1.c7 then subq_1.c5 else subq_1.c5 end
     as c1
from 
  (select  
        (select xxxxxxxx from students3)
           as c0, 
        ref_6.ttt as c1, 
        ref_2.ttt as c2, 
        ref_4.ttt as c3, 
        ref_6.student_id4 as c4, 
        (select xxxxxxxx from students3)
           as c5, 
        ref_3.student_id4 as c6, 
        case when ((1=1)) 
            or (ref_2.ttt ||
-- 1344593499
 ref_4.ttt) then ref_2.ttt else ref_2.ttt end
           as c7, 
        ref_4.xxxxxxxx as c8, 
        ref_2.student_id4 as c9, 
        ref_4.student_id4 as c10, 
        ref_5.xxxxxxxx as c11, 
        ref_5.ttt as c12
      from 
        (select  
                ref_0.student_id4 as c0, 
                ref_0.xxxxxxxx as c1
              from 
                students3 as ref_0
              where EXISTS (
                select  
                    ref_0.ttt as c0, 
                    ref_0.ttt as c1, 
                    ref_0.xxxxxxxx as c2, 
                    ref_0.ttt as c3
                  from 
                    students3 as ref_1
                  where ((1=1)) 
                    or ((1<>1)))) as subq_0
          inner join students3 as ref_2
              inner join students3 as ref_3
                left join students3 as ref_4
                on (ref_3.xxxxxxxx |
-- 606199759
 ref_3.xxxxxxxx)
              on ((ref_3.student_id4 <
-- 1012502954
 ref_2.xxxxxxxx) 
                  or (ref_3.ttt OR
-- 696947386
 ref_3.ttt))
            left join students3 as ref_5
              inner join students3 as ref_6
              on (ref_5.ttt = ref_6.ttt )
            on (ref_4.student_id4 is not NULL)
          on (subq_0.c0 = ref_3.student_id4 )
      where 31 <=
-- 1569229320
 ref_2.ttt) as subq_1
where (subq_1.c8 is NULL) 
  or (VALUES
-- 420544861
(
      subq_1.c9) XOR
-- 126107205
 case when subq_1.c4 LIKE
-- 1455590964
 subq_1.c11 then subq_1.c4 else subq_1.c4 end
      )