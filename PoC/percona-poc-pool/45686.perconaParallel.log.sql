select  
  subq_1.c6 as c0, 
  case when subq_1.c4 &
-- 131034161
 subq_1.c7 then subq_1.c6 else subq_1.c6 end
     as c1, 
  subq_1.c13 as c2, 
  case when subq_1.c11 is NULL then coalesce(subq_1.c11,
      subq_1.c6) else coalesce(subq_1.c11,
      subq_1.c6) end
     as c3, 
  subq_1.c9 as c4, 
  subq_1.c3 as c5, 
  subq_1.c9 as c6
from 
  (select  
        (select student_id3 from students)
           as c0, 
        subq_0.c9 as c1, 
        MBRIntersects
-- 1656775994
(
          subq_0.c19,
          subq_0.c14) as c2, 
        subq_0.c18 as c3, 
        subq_0.c8 as c4, 
        subq_0.c3 as c5, 
        subq_0.c0 as c6, 
        subq_0.c13 as c7, 
        subq_0.c14 as c8, 
        subq_0.c15 as c9, 
        subq_0.c7 as c10, 
        (select student_id2 from students)
           as c11, 
        YEARWEEK
-- 1517629959
(
          (select xxxxxxxx from students3)
            ,
          subq_0.c10) as c12, 
        subq_0.c22 as c13, 
        case when EXISTS (
            select  
                36 as c0, 
                subq_0.c10 as c1
              from 
                students as ref_2
              where ((1<>1)) 
                or ((1=1))) then 86 else 86 end
           as c14, 
        subq_0.c19 as c15, 
        subq_0.c10 as c16, 
        subq_0.c4 as c17
      from 
        (select  
              ref_0.student_id2 as c0, 
              ref_1.student_id3 as c1, 
              ref_0.student_id as c2, 
              ref_1.student_id3 as c3, 
              ref_0.student_id2 as c4, 
              ref_1.student_id2 as c5, 
              ref_1.student_id3 as c6, 
              (select student_id3 from students)
                 as c7, 
              ref_0.student_id as c8, 
              ref_1.student_id3 as c9, 
              (select ttt from students3)
                 as c10, 
              ref_1.student_id as c11, 
              ref_1.student_id3 as c12, 
              ref_1.student_id3 as c13, 
              ref_1.student_id2 as c14, 
              ref_0.student_id as c15, 
              (select student_id2 from students)
                 as c16, 
              ref_1.student_id as c17, 
              ref_1.student_id3 as c18, 
              ref_0.student_id3 as c19, 
              ref_1.student_id3 as c20, 
              ref_0.student_id3 as c21, 
              ref_0.student_id3 as c22
            from 
              students as ref_0
                left join students as ref_1
                on ((1<>1))
            where null ^
-- 1803054255
 (select xxxxxxxx from students3)
                ) as subq_0
      where subq_0.c10 <=
-- 1453137432
 subq_0.c1) as subq_1
where subq_1.c11 is not NULL