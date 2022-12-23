select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1
from 
  students as ref_0
        left join students3 as ref_1
        on (ref_0.student_id3 >=
-- 1329132133
 ref_1.student_id4)
      left join (select  
            ref_2.student_id2 as c0, 
            ref_2.student_id2 as c1
          from 
            students as ref_2
          where (ref_2.student_id2 is NULL) 
            or (EXISTS (
              select  
                  ref_3.student_id3 as c0, 
                  ref_2.student_id3 as c1, 
                  (select xxxxxxxx from students3)
                     as c2, 
                  ref_3.student_id2 as c3, 
                  ref_2.student_id2 as c4
                from 
                  students as ref_3
                where (select ttt from students3)
                     *
-- 1409959708
 (select student_id from students)
                    ))) as subq_0
      on ((1=1))
    right join (select  
          ref_4.student_id3 as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id3 as c2, 
          ref_4.student_id2 as c3, 
          ref_4.student_id3 as c4, 
          ref_4.student_id as c5, 
          ref_4.student_id3 as c6
        from 
          students as ref_4
        where ((select xxxxxxxx from students3)
               |
-- 937558955
 ref_4.student_id) 
          or ((1=1))) as subq_1
    on (((ref_1.xxxxxxxx ||
-- 1269400346
 ref_1.ttt) 
          and ((ref_1.xxxxxxxx XOR
-- 1336092622
 ref_1.xxxxxxxx) 
            or (ref_1.xxxxxxxx ||
-- 1269400346
 ref_1.ttt))) 
        and (ref_0.student_id2 is NULL))
where VALUES
-- 335635625
(
    subq_1.c3) LIKE
-- 1219407971
 subq_1.c2