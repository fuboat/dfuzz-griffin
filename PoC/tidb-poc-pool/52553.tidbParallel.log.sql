select  
  case when ref_0.xxxxxxxx /
-- 1153661748
 ref_0.student_id4 then subq_0.c0 else subq_0.c0 end
     as c0, 
  ref_0.xxxxxxxx as c1, 
  case when (ref_0.student_id4 AND
-- 2133246419
 ref_0.xxxxxxxx) 
      or (((ref_0.ttt *
-- 831143041
 ref_0.xxxxxxxx) 
          or (ref_0.xxxxxxxx >
-- 1257860798
 subq_0.c0)) 
        and (ref_0.student_id4 *
-- 763949151
 ref_0.ttt)) then subq_0.c0 else subq_0.c0 end
     as c2
from 
  students3 as ref_0
    right join (select  
          ref_1.ttt as c0
        from 
          students3 as ref_1
        where EXISTS (
          select  
              ref_1.xxxxxxxx as c0, 
              ref_3.ttt as c1, 
              ref_2.student_id as c2, 
              ref_2.student_id2 as c3, 
              ref_2.student_id3 as c4, 
              ref_1.student_id4 as c5, 
              ref_2.student_id2 as c6, 
              ref_1.ttt as c7, 
              ref_1.student_id4 as c8, 
              ref_1.xxxxxxxx as c9, 
              ref_2.student_id2 as c10, 
              ref_2.student_id as c11, 
              ref_1.ttt as c12, 
              82 as c13, 
              ref_2.student_id2 as c14
            from 
              students as ref_2
                inner join students3 as ref_3
                on ((1=1))
            where (select ttt from students3)
                 AND
-- 1067753675
 ref_2.student_id)) as subq_0
    on ((ref_0.student_id4 %
-- 223308246
 (select xxxxxxxx from students3)
            ) 
        or (ref_0.student_id4 ||
-- 19451109
 subq_0.c0))
where VALUES
-- 32027180
(
    ref_0.ttt) !=
-- 1573399478
 ref_0.xxxxxxxx