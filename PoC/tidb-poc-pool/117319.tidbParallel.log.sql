select  
  (select ttt from students3)
     as c0, 
  nullif(ref_4.xxxxxxxx,
    ref_5.xxxxxxxx) as c1, 
  subq_0.c0 as c2, 
  ref_5.student_id4 as c3
from 
  (select  
            ref_0.student_id3 as c0
          from 
            students as ref_0
          where ref_0.student_id3 is not NULL) as subq_0
      right join (select  
            ref_1.xxxxxxxx as c0, 
            (select student_id2 from students)
               as c1, 
            ref_1.student_id4 as c2
          from 
            students3 as ref_1
          where ref_1.ttt =
-- 1057467587
 ref_1.student_id4) as subq_1
      on (subq_1.c0 <>
-- 1069755936
 null)
    inner join students3 as ref_2
          right join students3 as ref_3
            right join students3 as ref_4
              right join students3 as ref_5
                inner join students as ref_6
                on (ref_5.student_id4 = ref_6.student_id )
              on ((((1=1)) 
                    or ((ref_4.student_id4 %
-- 1911759956
 (select xxxxxxxx from students3)
                          ) 
                      and (ref_5.xxxxxxxx is not NULL))) 
                  or ((1=1)))
            on (ref_3.student_id4 = ref_4.student_id4 )
          on ((ref_3.xxxxxxxx <>
-- 588219756
 ref_3.student_id4) 
              or ((1=1)))
        left join students as ref_7
        on ((ref_4.xxxxxxxx <>
-- 1069755936
 ref_2.ttt) 
            or (ref_2.xxxxxxxx *
-- 2142757034
 ref_7.student_id3))
      left join students3 as ref_8
        right join students3 as ref_9
        on (ref_8.xxxxxxxx AND
-- 816504794
 null)
      on (ref_7.student_id is not NULL)
    on ((ref_4.xxxxxxxx %
-- 1937477084
 subq_1.c1) 
        and (ref_4.xxxxxxxx |
-- 606199759
 ref_2.ttt))
where VALUES
-- 280707300
(
    ref_8.ttt) /
-- 1782436840
 ref_5.xxxxxxxx