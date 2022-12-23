select  
  subq_1.c1 as c0, 
  subq_1.c2 as c1, 
  subq_1.c0 as c2
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        ref_0.student_id2 as c2, 
        JSON_LENGTH
-- 566251819
(
          null) as c3, 
        ref_0.student_id3 as c4, 
        ref_0.student_id as c5
      from 
        students as ref_0
          right join (select  
                33 as c0
              from 
                students3 as ref_1
                  inner join students3 as ref_2
                  on (ref_2.ttt |
-- 65934396
 ref_1.student_id4)
              where (ref_2.xxxxxxxx ^
-- 2095255472
 ref_2.xxxxxxxx) 
                or (ref_1.student_id4 ||
-- 1516260054
 ref_2.student_id4)) as subq_0
          on ((EXISTS (
                select  
                    subq_0.c0 as c0, 
                    ref_3.student_id as c1, 
                    ref_3.student_id3 as c2, 
                    ref_0.student_id2 as c3, 
                    ref_3.student_id3 as c4, 
                    ref_3.student_id3 as c5, 
                    ref_0.student_id2 as c6, 
                    ref_3.student_id2 as c7, 
                    ref_3.student_id2 as c8, 
                    ref_3.student_id as c9, 
                    subq_0.c0 as c10, 
                    subq_0.c0 as c11, 
                    ref_0.student_id2 as c12, 
                    ref_0.student_id3 as c13, 
                    ref_0.student_id as c14
                  from 
                    students as ref_3
                  where ((select xxxxxxxx from students3)
                         &
-- 456959710
 (select ttt from students3)
                        ) 
                    or (ref_3.student_id MOD
-- 1368676368
 (select ttt from students3)
                        ))) 
              and ((select xxxxxxxx from students3)
                   &
-- 1052646493
 (select xxxxxxxx from students3)
                  ))
      where ref_0.student_id !=
-- 1813284967
 case when null =
-- 573401868
 (select ttt from students3)
               then VALUES
-- 1928170170
(
            ref_0.student_id3) else VALUES
-- 1928170170
(
            ref_0.student_id3) end
          ) as subq_1
where subq_1.c3 <
-- 614650272
 subq_1.c0