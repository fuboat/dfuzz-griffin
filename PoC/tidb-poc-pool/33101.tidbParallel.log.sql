select  
  subq_1.c2 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_1.c1 as c3, 
  subq_0.c1 as c4, 
  subq_1.c2 as c5, 
  subq_1.c6 as c6, 
  subq_1.c4 as c7, 
  subq_1.c0 as c8
from 
  (select  
          ref_1.student_id3 as c0, 
          ref_2.xxxxxxxx as c1
        from 
          students as ref_0
              inner join students as ref_1
              on ((1<>1))
            right join students3 as ref_2
            on (ref_2.ttt <
-- 1504569917
 ref_0.student_id3)
        where ref_2.xxxxxxxx is not NULL) as subq_0
    left join (select  
          ref_3.student_id3 as c0, 
          ref_3.student_id3 as c1, 
          ref_3.student_id3 as c2, 
          ref_3.student_id3 as c3, 
          ref_3.student_id as c4, 
          ref_3.student_id as c5, 
          28 as c6
        from 
          students as ref_3
        where null LIKE
-- 12260289
 2) as subq_1
    on ((select ttt from students3)
           <=
-- 1447267605
 subq_0.c0)
where subq_1.c6 XOR
-- 471990783
 nullif(case when (subq_1.c5 ||
-- 1421186593
 subq_0.c1) 
        or (case when subq_0.c1 ^
-- 40610537
 subq_0.c0 then null else null end
             %
-- 1369133069
 (select ttt from students3)
            ) then json_object
-- 741572589
(
        subq_0.c1,
        subq_0.c1) else json_object
-- 741572589
(
        subq_0.c1,
        subq_0.c1) end
      ,
    case when (select ttt from students3)
           <=
-- 1447267605
 case when subq_1.c5 ||
-- 927376882
 (select ttt from students3)
               then subq_1.c6 else subq_1.c6 end
           then VALUES
-- 1118520168
(
        subq_0.c0) else VALUES
-- 1118520168
(
        subq_0.c0) end
      )