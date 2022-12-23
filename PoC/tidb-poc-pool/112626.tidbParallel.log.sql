select  
  ref_3.student_id3 as c0, 
  ref_4.xxxxxxxx as c1, 
  ref_5.ttt as c2, 
  ref_6.student_id3 as c3, 
  subq_1.c6 as c4
from 
  (select  
            ref_1.student_id3 as c0, 
            ref_0.student_id4 as c1, 
            29 as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_1.student_id2 as c4, 
            ref_2.student_id2 as c5, 
            ref_1.student_id as c6, 
            ref_2.student_id2 as c7, 
            ref_0.xxxxxxxx as c8, 
            ref_0.student_id4 as c9, 
            ref_0.student_id4 as c10, 
            ref_2.student_id2 as c11, 
            (select student_id4 from students3)
               as c12, 
            ref_0.xxxxxxxx as c13
          from 
            students3 as ref_0
              inner join students as ref_1
                inner join students as ref_2
                on (ref_2.student_id3 is not NULL)
              on (ref_0.student_id4 = ref_2.student_id )
          where ref_1.student_id2 <
-- 296638053
 ref_1.student_id) as subq_0
      left join students as ref_3
        right join students3 as ref_4
        on ((((ref_4.ttt is not NULL) 
                or (ref_4.xxxxxxxx >
-- 773273718
 ref_4.ttt)) 
              or (ref_3.student_id <
-- 968961127
 ref_4.ttt)) 
            or (ref_4.ttt /
-- 180728634
 ref_3.student_id3))
      on (69 <>
-- 1308330959
 ref_4.ttt)
    right join students3 as ref_5
      left join students as ref_6
        inner join (select  
              ref_7.student_id3 as c0, 
              ref_7.student_id as c1, 
              ref_7.student_id3 as c2, 
              ref_7.student_id3 as c3, 
              ref_7.student_id3 as c4, 
              ref_7.student_id3 as c5, 
              ref_7.student_id3 as c6
            from 
              students as ref_7
            where ref_7.student_id3 >
-- 1944644439
 null) as subq_1
        on ((1=1))
      on ((subq_1.c2 !=
-- 1428800553
 ref_6.student_id2) 
          and (ref_5.xxxxxxxx >
-- 573401868
 ref_5.xxxxxxxx))
    on (((select student_id3 from students)
             is not NULL) 
        and (ref_3.student_id2 &
-- 1481163338
 (select student_id from students)
            ))
where VALUES
-- 485458701
(
    subq_0.c3) =
-- 207805037
 ref_5.ttt