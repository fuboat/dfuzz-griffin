select  
  subq_0.c1 as c0, 
  subq_0.c3 as c1, 
  subq_0.c1 as c2, 
  subq_0.c4 as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_5.student_id4 as c0, 
        case when (1=1) then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
           as c1, 
        ref_1.student_id as c2, 
        ref_0.student_id3 as c3, 
        ref_4.student_id4 as c4
      from 
        students as ref_0
            left join students as ref_1
            on (EXISTS (
                select  
                    (select ttt from students3)
                       as c0, 
                    ref_2.student_id4 as c1
                  from 
                    students3 as ref_2
                  where (1<>1)))
          right join students as ref_3
              right join students3 as ref_4
              on ((1<>1))
            left join students3 as ref_5
              right join students3 as ref_6
              on (ref_5.xxxxxxxx = ref_6.xxxxxxxx )
            on (ref_6.ttt OR
-- 996947684
 ref_4.ttt)
          on (ref_6.xxxxxxxx MOD
-- 1842734373
 null)
      where ATAN
-- 1571300213
(
          ref_5.student_id4,
          ref_5.xxxxxxxx) is NULL) as subq_0
where (subq_0.c1 ^
-- 697661741
 VALUES
-- 90461670
(
      subq_0.c3)) 
  or (nullif(case when (select student_id4 from students3)
             ||
-- 1353968635
 null then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      (select ttt from students3)
        ) %
-- 910045329
 subq_0.c0)