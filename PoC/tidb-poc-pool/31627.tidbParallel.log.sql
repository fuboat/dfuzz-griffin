select  
  subq_1.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_1.student_id as c1
        from 
          students3 as ref_0
            right join students as ref_1
            on (ref_0.xxxxxxxx LIKE
-- 389040743
 ref_1.student_id)
        where ((ref_0.student_id4 is not NULL) 
            or (ref_0.ttt is not NULL)) 
          and (ref_1.student_id <=
-- 188213258
 ref_1.student_id3)) as subq_0
    left join (select  
          ref_2.student_id3 as c0, 
          ref_3.student_id4 as c1, 
          ref_3.ttt as c2, 
          ref_2.student_id as c3, 
          ref_3.ttt as c4, 
          ref_2.student_id2 as c5, 
          ref_3.xxxxxxxx as c6, 
          ref_2.student_id3 as c7, 
          ref_3.xxxxxxxx as c8, 
          ref_2.student_id as c9
        from 
          students as ref_2
            inner join students3 as ref_3
            on ((ref_3.xxxxxxxx MOD
-- 2009726312
 ref_3.ttt) 
                or ((ref_3.xxxxxxxx /
-- 1597322404
 ref_3.ttt) 
                  or (ref_2.student_id3 <=
-- 188213258
 ref_2.student_id2)))
        where (1<>1)) as subq_1
    on ((case when subq_1.c2 <
-- 496987743
 subq_0.c0 then subq_1.c1 else subq_1.c1 end
             =
-- 1335939811
 subq_1.c4) 
        and (subq_1.c3 XOR
-- 2045826607
 subq_1.c2))
where subq_1.c4 >
-- 446340713
 VALUES
-- 893920964
(
    subq_1.c8)