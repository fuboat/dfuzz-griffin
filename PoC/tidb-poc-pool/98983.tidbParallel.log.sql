select  
  subq_0.c12 as c0, 
  subq_0.c11 as c1, 
  subq_0.c8 as c2
from 
  (select  
        ref_5.student_id2 as c0, 
        63 as c1, 
        case when ref_4.student_id3 !=
-- 962672025
 ref_3.xxxxxxxx then ref_2.ttt else ref_2.ttt end
           as c2, 
        ref_4.student_id as c3, 
        ref_1.ttt as c4, 
        ref_4.student_id as c5, 
        ref_3.student_id4 as c6, 
        ref_5.student_id3 as c7, 
        ref_4.student_id2 as c8, 
        ref_5.student_id as c9, 
        (select student_id2 from students)
           as c10, 
        ref_5.student_id as c11, 
        ref_4.student_id as c12, 
        ref_0.student_id as c13
      from 
        students as ref_0
              inner join students3 as ref_1
              on ((ref_0.student_id2 AND
-- 1857276549
 ref_1.xxxxxxxx) 
                  and (ref_0.student_id3 =
-- 1479214144
 ref_1.xxxxxxxx))
            inner join students3 as ref_2
              left join students3 as ref_3
              on (ref_3.ttt &
-- 734899758
 ref_2.ttt)
            on (ref_0.student_id2 |
-- 718088972
 ref_3.student_id4)
          left join students as ref_4
            inner join students as ref_5
            on (((ref_5.student_id2 <=
-- 1989344198
 ref_5.student_id2) 
                  or ((1=1))) 
                and (ref_4.student_id2 &
-- 695630512
 (select ttt from students3)
                    ))
          on (null LIKE
-- 1712266541
 ref_2.ttt)
      where ref_0.student_id XOR
-- 1320295809
 ref_1.ttt) as subq_0
where (nullif(subq_0.c10,
      subq_0.c5) <>
-- 410193971
 nullif(case when (14 <=
-- 260583252
 subq_0.c2) 
          and (subq_0.c2 =
-- 951958779
 subq_0.c2) then null else null end
        ,
      JSON_REMOVE
-- 1144664548
(
        (select xxxxxxxx from students3)
          ,
        subq_0.c8))) 
  or (VALUES
-- 1387518312
(
      subq_0.c4) ||
-- 579159539
 case when (1=1) then subq_0.c4 else subq_0.c4 end
      )