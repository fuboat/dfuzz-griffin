select  
  38 as c0, 
  ref_2.student_id as c1, 
  ref_2.student_id as c2, 
  subq_1.c3 as c3, 
  ref_2.student_id3 as c4, 
  ref_2.student_id3 as c5, 
  subq_1.c2 as c6, 
  case when (select xxxxxxxx from students3)
         is not NULL then subq_0.c1 else subq_0.c1 end
     as c7, 
  (select ttt from students3)
     as c8, 
  ref_2.student_id3 as c9, 
  ref_2.student_id2 as c10, 
  ref_2.student_id3 as c11, 
  subq_1.c2 as c12, 
  (select ttt from students3)
     as c13, 
  ref_2.student_id as c14, 
  (select student_id2 from students)
     as c15, 
  subq_0.c1 as c16, 
  subq_1.c0 as c17, 
  subq_1.c1 as c18
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id3 as c2
          from 
            students as ref_0
          where (select ttt from students3)
               ^
-- 114921437
 null) as subq_0
      right join (select  
            ref_1.student_id3 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id3 as c2, 
            ref_1.student_id3 as c3, 
            ref_1.student_id3 as c4, 
            ref_1.student_id3 as c5, 
            ref_1.student_id2 as c6, 
            ref_1.student_id2 as c7, 
            ref_1.student_id3 as c8, 
            ref_1.student_id as c9, 
            ref_1.student_id as c10, 
            ref_1.student_id3 as c11, 
            ref_1.student_id as c12
          from 
            students as ref_1
          where (1=1)) as subq_1
      on (subq_1.c5 %
-- 1382717965
 subq_0.c1)
    left join students as ref_2
    on (case when null *
-- 2091037287
 null then null else null end
           |
-- 1355705377
 (select ttt from students3)
          )
where coalesce(null,
    VALUES
-- 1525745336
(
      subq_1.c9)) ^
-- 765030798
 ref_2.student_id