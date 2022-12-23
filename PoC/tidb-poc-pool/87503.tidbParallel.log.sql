select  
  subq_0.c8 as c0, 
  55 as c1, 
  subq_0.c9 as c2, 
  subq_0.c12 as c3, 
  subq_0.c3 as c4, 
  subq_0.c12 as c5, 
  subq_0.c3 as c6, 
  subq_0.c6 as c7, 
  subq_0.c9 as c8
from 
  (select  
        RIGHT
-- 1096624394
(
          ref_4.student_id3,
          ref_2.ttt) as c0, 
        (select student_id2 from students)
           as c1, 
        ref_1.ttt as c2, 
        nullif(ref_7.xxxxxxxx,
          ref_6.xxxxxxxx) as c3, 
        ref_6.xxxxxxxx as c4, 
        case when ref_5.xxxxxxxx <=
-- 557465977
 ref_6.ttt then ref_4.student_id2 else ref_4.student_id2 end
           as c5, 
        (select xxxxxxxx from students3)
           as c6, 
        ref_6.xxxxxxxx as c7, 
        ref_3.ttt as c8, 
        ref_2.xxxxxxxx as c9, 
        ref_6.xxxxxxxx as c10, 
        ref_3.ttt as c11, 
        ref_7.xxxxxxxx as c12
      from 
        students3 as ref_0
                right join students3 as ref_1
                on (ref_1.student_id4 AND
-- 1733482873
 ref_0.xxxxxxxx)
              inner join students3 as ref_2
                inner join students3 as ref_3
                on ((ref_3.ttt |
-- 917821083
 ref_2.ttt) 
                    or (ref_3.student_id4 is not NULL))
              on (ref_1.student_id4 &&
-- 433905328
 ref_3.ttt)
            right join students as ref_4
              inner join students3 as ref_5
              on ((1<>1))
            on (ref_0.xxxxxxxx &
-- 1233139992
 ref_5.student_id4)
          inner join students3 as ref_6
            left join students3 as ref_7
            on (ref_6.xxxxxxxx = ref_7.xxxxxxxx )
          on (3 is not NULL)
      where (1=1)) as subq_0
where case when VALUES
-- 281614747
(
        subq_0.c8) =
-- 1056938541
 subq_0.c2 then subq_0.c5 else subq_0.c5 end
     <>
-- 1751613104
 subq_0.c10