select  
  case when LEFT
-- 282163470
(
        subq_0.c2,
        subq_0.c0) =
-- 288253051
 (select ttt from students3)
         then subq_0.c2 else subq_0.c2 end
     as c0
from 
  (select  
        ref_5.student_id4 as c0, 
        ref_3.xxxxxxxx as c1, 
        ref_1.xxxxxxxx as c2
      from 
        students as ref_0
            right join students3 as ref_1
            on ((select xxxxxxxx from students3)
                   <=
-- 562801717
 ref_0.student_id)
          inner join students as ref_2
                right join students3 as ref_3
                  left join students3 as ref_4
                  on ((ref_3.student_id4 &&
-- 1690501701
 ref_4.xxxxxxxx) 
                      and ((ref_3.ttt &
-- 1668182161
 ref_4.ttt) 
                        and (ref_4.student_id4 <=
-- 193422787
 ref_4.student_id4)))
                on ((1=1))
              inner join students3 as ref_5
                left join students3 as ref_6
                  left join students as ref_7
                  on ((1<>1))
                on (ref_5.student_id4 = ref_6.student_id4 )
              on ((1=1))
            right join students as ref_8
            on ((1<>1))
          on ((1<>1))
      where ref_4.ttt =
-- 204080836
 ref_3.xxxxxxxx) as subq_0
where case when subq_0.c0 is not NULL then VALUES
-- 568382426
(
      subq_0.c1) else VALUES
-- 568382426
(
      subq_0.c1) end
     >=
-- 1780545197
 case when subq_0.c1 <>
-- 1489640577
 (select student_id from students)
         then subq_0.c0 else subq_0.c0 end
    