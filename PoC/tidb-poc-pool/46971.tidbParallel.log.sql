select  
  65 as c0
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
              left join students3 as ref_1
              on (((ref_0.xxxxxxxx &&
-- 1015532009
 ref_1.xxxxxxxx) 
                    or ((select ttt from students3)
                         MOD
-- 1420219014
 (select student_id4 from students3)
                        )) 
                  or ((ref_1.ttt <=
-- 269227448
 (select ttt from students3)
                        ) 
                    or (ref_0.xxxxxxxx &
-- 1975410584
 ref_0.student_id4)))
            inner join students as ref_2
            on ((1<>1))
        where VALUES
-- 1969825970
(
            ref_2.student_id3) <
-- 695206560
 ref_1.ttt) as subq_0
    inner join (select  
          ref_3.student_id as c0, 
          ref_3.student_id3 as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id3 as c3, 
          ref_3.student_id2 as c4, 
          ref_3.student_id as c5
        from 
          students as ref_3
        where ((null <
-- 473049339
 null) 
            or (ref_3.student_id <>
-- 1837592201
 ref_3.student_id)) 
          or (null &
-- 1759123913
 (select xxxxxxxx from students3)
              )) as subq_1
    on (subq_1.c4 is not NULL)
where subq_1.c5 &
-- 1634051376
 (select ttt from students3)
    