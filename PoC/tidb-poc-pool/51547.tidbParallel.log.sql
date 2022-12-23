select  
  nullif(ref_0.student_id4,
    coalesce(ref_1.student_id4,
      case when ref_7.ttt is NULL then ref_10.student_id3 else ref_10.student_id3 end
        )) as c0, 
  ref_2.student_id as c1, 
  ref_12.student_id2 as c2, 
  ref_12.student_id2 as c3
from 
  students3 as ref_0
        right join students3 as ref_1
            left join students as ref_2
              inner join students3 as ref_3
              on (ref_2.student_id2 |
-- 378469911
 ref_3.ttt)
            on (ref_1.xxxxxxxx |
-- 151519934
 ref_3.ttt)
          left join students as ref_4
          on ((ref_1.xxxxxxxx >
-- 1737518944
 ref_1.xxxxxxxx) 
              or (ref_1.xxxxxxxx %
-- 1100661313
 ref_3.xxxxxxxx))
        on (ref_4.student_id2 MOD
-- 1411328205
 (select student_id4 from students3)
              )
      inner join students as ref_5
          left join students3 as ref_6
                right join students3 as ref_7
                on ((ref_7.student_id4 |
-- 1392740049
 ref_6.xxxxxxxx) 
                    or (ref_6.ttt <
-- 480298490
 ref_7.student_id4))
              inner join students3 as ref_8
              on ((select xxxxxxxx from students3)
                     <
-- 1450573622
 (select ttt from students3)
                    )
            inner join students3 as ref_9
              inner join students as ref_10
              on (ref_9.student_id4 <>
-- 638422090
 ref_9.ttt)
            on (ref_6.xxxxxxxx = ref_9.xxxxxxxx )
          on ((null OR
-- 1788014412
 ref_7.xxxxxxxx) 
              and (ref_10.student_id2 >
-- 882160379
 ref_6.ttt))
        inner join students3 as ref_11
        on (ref_10.student_id2 ^
-- 738393740
 ref_10.student_id2)
      on (ref_4.student_id MOD
-- 1411328205
 ref_2.student_id3)
    left join students as ref_12
    on (ref_11.student_id4 LIKE
-- 2416949
 ref_10.student_id2)
where VALUES
-- 1517358825
(
    ref_7.xxxxxxxx) <=
-- 404158660
 ref_9.xxxxxxxx