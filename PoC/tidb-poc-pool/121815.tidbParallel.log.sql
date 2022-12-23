select  
  subq_2.c3 as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_1.c10 as c1, 
        subq_1.c1 as c2, 
        subq_1.c7 as c3, 
        subq_0.c0 as c4, 
        subq_1.c1 as c5
      from 
        (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id2 as c1
              from 
                students as ref_0
              where (ref_0.student_id2 |
-- 488663950
 (select xxxxxxxx from students3)
                    ) 
                and (((1=1)) 
                  or (((select ttt from students3)
                         /
-- 1626276121
 null) 
                    or ((1<>1))))) as subq_0
          right join (select  
                ref_1.student_id3 as c0, 
                ref_2.ttt as c1, 
                ref_1.student_id as c2, 
                ref_1.student_id as c3, 
                ref_2.student_id4 as c4, 
                ref_2.ttt as c5, 
                ref_2.xxxxxxxx as c6, 
                ref_2.ttt as c7, 
                (select xxxxxxxx from students3)
                   as c8, 
                ref_2.ttt as c9, 
                ref_1.student_id3 as c10, 
                ref_2.xxxxxxxx as c11, 
                ref_2.student_id4 as c12
              from 
                students as ref_1
                  left join students3 as ref_2
                  on (ref_1.student_id >=
-- 1309383303
 ref_2.student_id4)
              where (1=1)) as subq_1
          on (subq_1.c7 *
-- 200747796
 subq_1.c6)
      where (subq_1.c8 &
-- 855636226
 subq_1.c1) 
        or (EXISTS (
          select  
              subq_1.c5 as c0, 
              subq_1.c10 as c1, 
              subq_1.c5 as c2, 
              subq_0.c1 as c3
            from 
              students as ref_3
            where EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_4.student_id2 as c1, 
                  subq_0.c1 as c2, 
                  ref_4.student_id2 as c3, 
                  ref_4.student_id as c4, 
                  subq_1.c10 as c5
                from 
                  students as ref_4
                where subq_1.c8 &
-- 1036140795
 46)))) as subq_2
where case when (1<>1) then VALUES
-- 1675439379
(
      subq_2.c0) else VALUES
-- 1675439379
(
      subq_2.c0) end
     XOR
-- 394633074
 subq_2.c2