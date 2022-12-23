select  
  subq_0.c0 as c0, 
  4 as c1, 
  case when UCASE
-- 717771586
(
        (select student_id4 from students3)
          ) is not NULL then subq_0.c0 else subq_0.c0 end
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_1.xxxxxxxx as c0
      from 
        students as ref_0
            right join students3 as ref_1
              left join students as ref_2
                inner join students3 as ref_3
                on (ref_3.xxxxxxxx >=
-- 418775270
 ref_3.ttt)
              on (ref_1.xxxxxxxx = ref_3.xxxxxxxx )
            on ((ref_1.xxxxxxxx MOD
-- 239306466
 40) 
                or (ref_0.student_id =
-- 270683403
 ref_1.ttt))
          inner join students as ref_4
            right join students3 as ref_5
              left join students3 as ref_6
              on (ref_5.student_id4 = ref_6.student_id4 )
            on (ref_6.ttt <=
-- 2045165483
 ref_4.student_id)
          on (ref_5.ttt is NULL)
      where ref_1.xxxxxxxx *
-- 1074271246
 ref_6.ttt) as subq_0
where case when ((subq_0.c0 >
-- 1832237385
 subq_0.c0) 
        and (subq_0.c0 >
-- 1799419879
 null)) 
      and ((1=1)) then VALUES
-- 943639044
(
      subq_0.c0) else VALUES
-- 943639044
(
      subq_0.c0) end
     /
-- 2042173528
 (select student_id4 from students3)
    