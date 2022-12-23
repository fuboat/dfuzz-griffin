select  
  subq_0.c3 as c0, 
  case when ((1=1)) 
      or (subq_0.c3 >
-- 1927495994
 subq_0.c0) then subq_0.c5 else subq_0.c5 end
     as c1, 
  subq_0.c4 as c2, 
  (select student_id from students)
     as c3, 
  POW
-- 623678685
(
    coalesce(subq_0.c0,
      coalesce(subq_0.c0,
        subq_0.c2)),
    subq_0.c3) as c4, 
  subq_0.c0 as c5, 
  subq_0.c5 as c6, 
  subq_0.c2 as c7, 
  subq_0.c2 as c8, 
  cot
-- 1669817857
(
    case when subq_0.c6 %
-- 1100661313
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
      ) as c9, 
  subq_0.c6 as c10, 
  subq_0.c6 as c11, 
  subq_0.c4 as c12, 
  case when (subq_0.c2 is not NULL) 
      and (subq_0.c4 &
-- 1264095060
 subq_0.c6) then subq_0.c3 else subq_0.c3 end
     as c13, 
  subq_0.c3 as c14, 
  subq_0.c6 as c15
from 
  (select  
        ref_3.ttt as c0, 
        ref_3.xxxxxxxx as c1, 
        ref_4.ttt as c2, 
        ref_4.student_id4 as c3, 
        ref_0.student_id2 as c4, 
        65 as c5, 
        ref_6.xxxxxxxx as c6
      from 
        students as ref_0
            left join students3 as ref_1
                right join students as ref_2
                on ((select ttt from students3)
                       <>
-- 260152959
 ref_1.student_id4)
              inner join students3 as ref_3
                right join students3 as ref_4
                on ((1=1))
              on (ref_1.xxxxxxxx = ref_3.xxxxxxxx )
            on (ref_1.ttt &
-- 760313750
 ref_4.xxxxxxxx)
          inner join students3 as ref_5
            left join students3 as ref_6
            on (null MOD
-- 1877565100
 ref_5.ttt)
          on (ref_4.xxxxxxxx |
-- 524133589
 ref_1.xxxxxxxx)
      where ref_3.xxxxxxxx &
-- 1956297539
 ref_1.student_id4) as subq_0
where VALUES
-- 146266066
(
    subq_0.c1) =
-- 1065311705
 subq_0.c0