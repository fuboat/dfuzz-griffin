select  
  72 as c0
from 
  (select  
        subq_0.c0 as c0, 
        case when subq_0.c0 is NULL then (select student_id from students)
             else (select student_id from students)
             end
           as c1, 
        74 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        (select xxxxxxxx from students3)
           as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        greatest
-- 1985550054
(
          case when (EXISTS (
                select  
                    ref_1.student_id3 as c0, 
                    subq_0.c0 as c1, 
                    ref_1.student_id3 as c2, 
                    ref_1.student_id2 as c3, 
                    subq_0.c0 as c4, 
                    subq_0.c0 as c5
                  from 
                    students as ref_1
                  where ref_1.student_id2 %
-- 785049477
 subq_0.c0)) 
              and (null <
-- 1202139156
 null) then null else null end
            ,
          (select student_id4 from students3)
            ) as c10, 
        subq_0.c0 as c11
      from 
        (select  
              (select ttt from students3)
                 as c0
            from 
              students3 as ref_0
            where 73 LIKE
-- 449170859
 ref_0.xxxxxxxx) as subq_0
      where subq_0.c0 <=
-- 1385364151
 (select student_id from students)
          ) as subq_1
where ((1=1)) 
  or (((1<>1)) 
    or (ST_GeomCollFromTxt
-- 685023054
(
        (select xxxxxxxx from students3)
          ) &
-- 1979374970
 null))