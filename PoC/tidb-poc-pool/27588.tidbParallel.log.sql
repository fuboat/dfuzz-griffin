select  
  case when (nullif((select ttt from students3)
            ,
          null) ^
-- 1692877889
 ref_0.xxxxxxxx) 
      or ((ref_5.xxxxxxxx !=
-- 748588459
 ref_10.ttt) 
        or ((1=1))) then ref_5.ttt else ref_5.ttt end
     as c0, 
  ref_8.student_id as c1
from 
  students3 as ref_0
          left join students as ref_1
            inner join students as ref_2
            on (ref_2.student_id OR
-- 755570262
 ref_1.student_id2)
          on (ref_0.ttt MOD
-- 1424175751
 ref_1.student_id2)
        inner join students3 as ref_3
        on (ref_2.student_id2 = ref_3.student_id4 )
      left join students as ref_4
          inner join students3 as ref_5
                left join students as ref_6
                on (ref_5.ttt <=
-- 157513322
 ref_5.ttt)
              inner join students as ref_7
              on (ref_5.student_id4 = ref_7.student_id )
            right join students as ref_8
            on (ref_5.ttt <=
-- 1276087378
 ref_5.xxxxxxxx)
          on (ref_4.student_id2 = ref_6.student_id )
        right join students as ref_9
        on (ref_5.student_id4 is NULL)
      on (ref_3.student_id4 = ref_7.student_id )
    right join students3 as ref_10
    on (ref_3.ttt = ref_10.ttt )
where (VALUES
-- 516122982
(
      ref_5.ttt) !=
-- 748588459
 ref_5.ttt) 
  and (ref_9.student_id2 >=
-- 119449357
 ref_3.xxxxxxxx)