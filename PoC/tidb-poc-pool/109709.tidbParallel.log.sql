select  
  ref_0.student_id2 as c0, 
  ref_0.student_id2 as c1
from 
  students as ref_0
    right join (select  
            ref_1.student_id3 as c0, 
            96 as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id as c3, 
            ref_1.student_id2 as c4
          from 
            students as ref_1
          where (EXISTS (
              select  
                  ref_2.student_id4 as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id3 as c2, 
                  ref_2.ttt as c3, 
                  ref_1.student_id2 as c4, 
                  ref_1.student_id as c5, 
                  ref_1.student_id3 as c6, 
                  ref_2.ttt as c7
                from 
                  students3 as ref_2
                where (ref_1.student_id3 |
-- 2073785404
 ref_2.xxxxxxxx) 
                  or (EXISTS (
                    select  
                        ref_1.student_id3 as c0, 
                        ref_3.student_id3 as c1, 
                        ref_1.student_id3 as c2, 
                        ref_3.student_id as c3, 
                        ref_3.student_id as c4, 
                        ref_2.student_id4 as c5, 
                        ref_3.student_id2 as c6, 
                        ref_2.student_id4 as c7, 
                        ref_2.xxxxxxxx as c8
                      from 
                        students as ref_3
                      where ref_1.student_id2 <=
-- 1308044878
 ref_2.student_id4)))) 
            or (4 is not NULL)) as subq_0
      left join (select  
            ref_4.ttt as c0, 
            ref_4.xxxxxxxx as c1, 
            (select xxxxxxxx from students3)
               as c2, 
            ref_4.xxxxxxxx as c3, 
            ref_4.ttt as c4, 
            ref_4.ttt as c5, 
            ref_4.xxxxxxxx as c6, 
            ref_4.xxxxxxxx as c7, 
            ref_4.student_id4 as c8, 
            ref_4.ttt as c9
          from 
            students3 as ref_4
          where ref_4.ttt <=
-- 502278611
 ref_4.ttt) as subq_1
      on ((1=1))
    on (subq_0.c1 OR
-- 1707056552
 subq_0.c3)
where (null =
-- 1307565984
 subq_1.c2) 
  or (subq_1.c4 AND
-- 1781999754
 VALUES
-- 540380270
(
      subq_1.c5))