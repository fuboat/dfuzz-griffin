select  
  subq_0.c8 as c0, 
  nullif(subq_0.c0,
    subq_0.c0) as c1, 
  case when null OR
-- 70788355
 subq_0.c3 then subq_0.c5 else subq_0.c5 end
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c3 as c4, 
  subq_0.c7 as c5, 
  subq_0.c9 as c6
from 
  (select  
        ref_5.student_id4 as c0, 
        ref_1.student_id3 as c1, 
        nullif(ref_3.student_id2,
          ref_0.student_id) as c2, 
        MOD
-- 1478633400
(
          ref_5.ttt,
          ref_3.student_id) as c3, 
        (select student_id3 from students)
           as c4, 
        ref_5.student_id4 as c5, 
        case when (ref_6.student_id4 *
-- 1760243555
 ref_2.student_id) 
            or ((1<>1)) then ref_4.student_id3 else ref_4.student_id3 end
           as c6, 
        ref_6.xxxxxxxx as c7, 
        ref_3.student_id as c8, 
        ref_0.student_id as c9
      from 
        students as ref_0
            left join students as ref_1
            on (ref_0.student_id3 is not NULL)
          right join students as ref_2
                right join students as ref_3
                  left join students as ref_4
                  on ((1=1))
                on ((1<>1))
              inner join students3 as ref_5
              on (ref_5.ttt >
-- 1566288819
 ref_5.xxxxxxxx)
            left join students3 as ref_6
            on ((select student_id4 from students3)
                   OR
-- 1369356620
 ref_6.xxxxxxxx)
          on ((EXISTS (
                select  
                    ref_6.xxxxxxxx as c0
                  from 
                    students3 as ref_7
                  where ref_7.ttt &
-- 760313750
 ref_7.xxxxxxxx)) 
              or ((ref_4.student_id2 is NULL) 
                or (ref_6.xxxxxxxx &&
-- 1572276965
 ref_6.student_id4)))
      where ref_5.xxxxxxxx &
-- 1975960378
 ref_6.xxxxxxxx) as subq_0
where VALUES
-- 1001271361
(
    subq_0.c3) |
-- 786039021
 POWER
-- 1387516123
(
    subq_0.c7,
    RADIANS
-- 894617267
(
      subq_0.c7))