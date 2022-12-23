select  
  subq_0.c0 as c0
from 
  (select  
        ref_1.ttt as c0
      from 
        students3 as ref_0
                right join students3 as ref_1
                on (((ref_0.xxxxxxxx <>
-- 376544687
 ref_1.student_id4) 
                      and (ref_0.student_id4 >
-- 459860081
 ref_1.ttt)) 
                    or (ref_0.xxxxxxxx MOD
-- 1537387453
 (select student_id4 from students3)
                        ))
              right join students as ref_2
              on (ref_0.xxxxxxxx <=
-- 2141416429
 (select student_id from students)
                    )
            inner join students as ref_3
                inner join students3 as ref_4
                on (ref_3.student_id3 = ref_4.student_id4 )
              inner join students3 as ref_5
              on (ref_4.ttt =
-- 2140735740
 (select ttt from students3)
                    )
            on (ref_4.xxxxxxxx <
-- 1230886687
 ref_2.student_id2)
          right join students as ref_6
          on (ref_3.student_id3 is NULL)
      where EXISTS (
        select  
            ref_3.student_id3 as c0, 
            ref_2.student_id2 as c1, 
            (select student_id from students)
               as c2, 
            ref_7.student_id3 as c3, 
            ref_0.student_id4 as c4, 
            ref_1.student_id4 as c5, 
            ref_8.xxxxxxxx as c6, 
            ref_8.xxxxxxxx as c7
          from 
            students as ref_7
              left join students3 as ref_8
              on (ref_7.student_id is NULL)
          where (ref_1.ttt MOD
-- 1440727863
 ref_5.xxxxxxxx) 
            or ((null /
-- 1307347180
 ref_8.ttt) 
              and (ref_5.ttt |
-- 65934396
 ref_5.xxxxxxxx)))) as subq_0
where (select student_id from students)
     !=
-- 2008572202
 cot
-- 666647974
(
    case when case when ((select xxxxxxxx from students3)
                 /
-- 213576803
 null) 
            or (subq_0.c0 OR
-- 998256876
 subq_0.c0) then VALUES
-- 1677930180
(
            subq_0.c0) else VALUES
-- 1677930180
(
            subq_0.c0) end
           >=
-- 1645911225
 null then RAND
-- 796000064
(
        (select xxxxxxxx from students3)
          ) else RAND
-- 796000064
(
        (select xxxxxxxx from students3)
          ) end
      )