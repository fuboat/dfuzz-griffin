select  
  subq_1.c4 as c0
from 
  (select  
            ref_0.student_id as c0, 
            49 as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id2 as c7, 
            ref_0.student_id3 as c8, 
            76 as c9, 
            ref_0.student_id2 as c10, 
            ref_0.student_id2 as c11, 
            ref_0.student_id3 as c12, 
            ref_0.student_id2 as c13, 
            ref_0.student_id3 as c14, 
            ref_0.student_id2 as c15
          from 
            students as ref_0
          where (((ref_0.student_id2 &&
-- 1284218236
 ref_0.student_id) 
                and (null %
-- 684714733
 (select ttt from students3)
                    )) 
              and (((select xxxxxxxx from students3)
                     *
-- 1475160574
 (select student_id4 from students3)
                    ) 
                and ((null >
-- 1827462271
 (select ttt from students3)
                      ) 
                  or ((1<>1))))) 
            and (ref_0.student_id2 &
-- 1703387973
 ref_0.student_id3)) as subq_0
      inner join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id3 as c3, 
            86 as c4
          from 
            students as ref_1
          where ref_1.student_id !=
-- 1539114462
 null) as subq_1
      on ((select ttt from students3)
             &&
-- 260391565
 (select ttt from students3)
            )
    left join students3 as ref_2
    on ((ref_2.ttt >=
-- 738919447
 subq_0.c9) 
        or ((1<>1)))
where VALUES
-- 1424722137
(
    ref_2.xxxxxxxx) |
-- 91431327
 ref_2.xxxxxxxx