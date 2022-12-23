select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1
from 
  (select  
        VALUES
-- 195297908
(
          ref_1.ttt) as c0, 
        ref_6.student_id4 as c1, 
        ref_5.student_id4 as c2, 
        ref_4.student_id2 as c3
      from 
        students as ref_0
              left join students3 as ref_1
                left join students as ref_2
                on ((ref_1.ttt %
-- 939866008
 ref_1.ttt) 
                    or (ref_1.ttt ||
-- 195103165
 ref_1.ttt))
              on (ref_1.xxxxxxxx %
-- 1976841203
 ref_1.xxxxxxxx)
            inner join students3 as ref_3
              left join students as ref_4
              on (ref_3.student_id4 = ref_4.student_id )
            on (ref_1.ttt >
-- 1415056539
 ref_1.ttt)
          right join students3 as ref_5
                left join students3 as ref_6
                on (((select student_id4 from students3)
                         LIKE
-- 1434827330
 ref_6.ttt) 
                    or ((ref_6.xxxxxxxx >
-- 485698638
 ref_5.student_id4) 
                      and (((ref_6.xxxxxxxx LIKE
-- 1255718783
 ref_5.student_id4) 
                          or (ref_6.student_id4 ||
-- 797821405
 1)) 
                        and (ref_5.student_id4 %
-- 1351100706
 ref_6.ttt))))
              inner join students3 as ref_7
                inner join students as ref_8
                on ((1=1))
              on (ref_5.xxxxxxxx XOR
-- 359044119
 ref_6.xxxxxxxx)
            right join students as ref_9
            on (ref_9.student_id &
-- 759264227
 ref_5.student_id4)
          on ((1=1))
      where 18 OR
-- 1476095947
 (select student_id from students)
          ) as subq_0
where subq_0.c3 OR
-- 1476095947
 case when null >=
-- 855823448
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
    