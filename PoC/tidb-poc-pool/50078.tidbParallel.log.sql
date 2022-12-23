select  
  subq_0.c5 as c0, 
  (select ttt from students3)
     as c1, 
  subq_0.c8 as c2
from 
  (select  
        ref_1.student_id as c0, 
        ref_0.student_id2 as c1, 
        ref_2.xxxxxxxx as c2, 
        ref_5.student_id3 as c3, 
        ref_1.student_id as c4, 
        ref_1.student_id3 as c5, 
        ref_4.xxxxxxxx as c6, 
        94 as c7, 
        ref_5.student_id as c8
      from 
        students as ref_0
          right join students as ref_1
              left join students3 as ref_2
                right join students3 as ref_3
                  right join students3 as ref_4
                  on ((ref_4.xxxxxxxx is not NULL) 
                      and (ref_4.xxxxxxxx is not NULL))
                on (ref_2.xxxxxxxx = ref_4.xxxxxxxx )
              on (ref_1.student_id2 = ref_4.student_id4 )
            right join students as ref_5
            on (ref_2.xxxxxxxx <=
-- 707900973
 ref_2.xxxxxxxx)
          on ((select ttt from students3)
                 AND
-- 767066249
 ref_3.ttt)
      where ref_3.ttt <=
-- 1447267605
 ref_1.student_id) as subq_0
where VALUES
-- 1612071710
(
    subq_0.c2) =
-- 2006811972
 subq_0.c2