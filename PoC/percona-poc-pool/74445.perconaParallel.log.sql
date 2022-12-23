select  
  subq_1.c16 as c0, 
  subq_1.c15 as c1
from 
  (select  
        (select xxxxxxxx from students3)
           as c0, 
        case when EXISTS (
            select  
                (select student_id3 from students)
                   as c0
              from 
                students as ref_1
              where subq_0.c23 ^
-- 332920983
 (select ttt from students3)
                  ) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c1, 
        subq_0.c6 as c2, 
        (select student_id4 from students3)
           as c3, 
        subq_0.c6 as c4, 
        subq_0.c31 as c5, 
        subq_0.c28 as c6, 
        subq_0.c29 as c7, 
        subq_0.c6 as c8, 
        subq_0.c11 as c9, 
        40 as c10, 
        (select student_id2 from students)
           as c11, 
        subq_0.c1 as c12, 
        subq_0.c1 as c13, 
        subq_0.c23 as c14, 
        subq_0.c28 as c15, 
        subq_0.c13 as c16, 
        (select student_id4 from students3)
           as c17, 
        case when (1<>1) then subq_0.c19 else subq_0.c19 end
           as c18, 
        subq_0.c26 as c19, 
        subq_0.c0 as c20
      from 
        (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id2 as c4, 
              79 as c5, 
              (select xxxxxxxx from students3)
                 as c6, 
              ref_0.student_id as c7, 
              ref_0.student_id2 as c8, 
              9 as c9, 
              ref_0.student_id as c10, 
              ref_0.student_id as c11, 
              ref_0.student_id2 as c12, 
              ref_0.student_id3 as c13, 
              ref_0.student_id2 as c14, 
              (select student_id2 from students)
                 as c15, 
              ref_0.student_id2 as c16, 
              ref_0.student_id2 as c17, 
              ref_0.student_id3 as c18, 
              ref_0.student_id3 as c19, 
              ref_0.student_id2 as c20, 
              16 as c21, 
              ref_0.student_id3 as c22, 
              (select ttt from students3)
                 as c23, 
              ref_0.student_id as c24, 
              ref_0.student_id as c25, 
              ref_0.student_id as c26, 
              ref_0.student_id3 as c27, 
              ref_0.student_id2 as c28, 
              ref_0.student_id2 as c29, 
              ref_0.student_id as c30, 
              ref_0.student_id as c31, 
              ref_0.student_id3 as c32, 
              ref_0.student_id3 as c33
            from 
              students as ref_0
            where (1<>1)) as subq_0
      where (EXISTS (
          select  
              subq_0.c15 as c0, 
              ref_2.ttt as c1, 
              subq_0.c19 as c2, 
              89 as c3, 
              ref_2.ttt as c4, 
              subq_0.c33 as c5, 
              subq_0.c32 as c6, 
              ref_2.student_id4 as c7
            from 
              students3 as ref_2
            where subq_0.c6 MOD
-- 783079843
 subq_0.c5)) 
        or (subq_0.c6 /
-- 1870855641
 subq_0.c6)) as subq_1
where (subq_1.c14 |
-- 995397775
 subq_1.c14) 
  or (subq_1.c2 is NULL)