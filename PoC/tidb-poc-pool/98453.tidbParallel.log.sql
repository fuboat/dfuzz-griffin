select  
  subq_0.c2 as c0, 
  ref_5.student_id as c1, 
  ref_5.student_id2 as c2, 
  ref_5.student_id as c3, 
  subq_0.c5 as c4
from 
  (select  
          ref_1.xxxxxxxx as c0, 
          ref_1.xxxxxxxx as c1, 
          ref_4.student_id4 as c2, 
          ref_3.student_id3 as c3, 
          ref_0.student_id4 as c4, 
          ref_4.ttt as c5, 
          ref_4.student_id4 as c6, 
          ref_3.student_id as c7, 
          ref_1.student_id4 as c8, 
          (select student_id4 from students3)
             as c9, 
          ref_3.student_id3 as c10, 
          ref_0.xxxxxxxx as c11, 
          ref_4.student_id4 as c12, 
          ref_3.student_id as c13, 
          ref_3.student_id2 as c14, 
          ref_4.xxxxxxxx as c15
        from 
          students3 as ref_0
                right join students3 as ref_1
                on (EXISTS (
                    select  
                        (select student_id2 from students)
                           as c0, 
                        (select xxxxxxxx from students3)
                           as c1, 
                        ref_2.ttt as c2
                      from 
                        students3 as ref_2
                      where (ref_2.xxxxxxxx is NULL) 
                        and ((1<>1))))
              inner join students as ref_3
              on (ref_0.ttt !=
-- 1957747793
 (select student_id4 from students3)
                    )
            inner join students3 as ref_4
            on (ref_4.ttt LIKE
-- 860516127
 ref_3.student_id3)
        where ((ref_1.xxxxxxxx OR
-- 159473059
 ref_0.xxxxxxxx) 
            or ((select student_id from students)
                 LIKE
-- 561717988
 ref_0.xxxxxxxx)) 
          or (ref_0.ttt !=
-- 1804289383
 ref_0.ttt)) as subq_0
    right join students as ref_5
    on ((15 is NULL) 
        or (subq_0.c0 <=
-- 407487131
 85))
where subq_0.c5 ^
-- 1968217462
 VALUES
-- 332682669
(
    subq_0.c11)