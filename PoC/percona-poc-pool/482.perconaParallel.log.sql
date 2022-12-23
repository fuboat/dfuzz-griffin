select  
  subq_1.c5 as c0, 
  ST_IsEmpty
-- 433128311
(
    (select ttt from students3)
      ) as c1, 
  case when subq_1.c9 ^
-- 2082433318
 subq_1.c7 then subq_1.c6 else subq_1.c6 end
     as c2, 
  subq_1.c8 as c3, 
  subq_1.c9 as c4, 
  subq_1.c10 as c5, 
  subq_1.c13 as c6, 
  10 as c7, 
  subq_1.c9 as c8, 
  subq_1.c7 as c9, 
  subq_1.c2 as c10
from 
  (select  
        subq_0.c12 as c0, 
        (select xxxxxxxx from students3)
           as c1, 
        subq_0.c2 as c2, 
        ref_0.student_id as c3, 
        subq_0.c5 as c4, 
        ref_0.student_id as c5, 
        subq_0.c4 as c6, 
        ref_0.student_id3 as c7, 
        subq_0.c6 as c8, 
        ref_0.student_id as c9, 
        subq_0.c0 as c10, 
        ref_0.student_id3 as c11, 
        case when EXISTS (
            select  
                (select student_id2 from students)
                   as c0
              from 
                students as ref_3
              where (select ttt from students3)
                   ^
-- 1484298825
 subq_0.c10) then (select student_id from students)
             else (select student_id from students)
             end
           as c12, 
        subq_0.c9 as c13
      from 
        students as ref_0
          left join (select  
                ref_1.student_id3 as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id3 as c3, 
                ref_1.student_id as c4, 
                ref_1.student_id2 as c5, 
                ref_1.student_id3 as c6, 
                ref_1.student_id2 as c7, 
                ref_1.student_id2 as c8, 
                ref_1.student_id2 as c9, 
                (select xxxxxxxx from students3)
                   as c10, 
                ref_1.student_id3 as c11, 
                ref_1.student_id3 as c12
              from 
                students as ref_1
              where (EXISTS (
                  select  
                      ref_2.student_id as c0, 
                      ref_2.student_id as c1, 
                      ref_2.student_id as c2, 
                      ref_1.student_id as c3, 
                      ref_1.student_id3 as c4, 
                      ref_2.student_id2 as c5, 
                      ref_2.student_id as c6
                    from 
                      students as ref_2
                    where (1=1))) 
                or (((select ttt from students3)
                       AND
-- 1323873720
 (select xxxxxxxx from students3)
                      ) 
                  and (null =
-- 1731559849
 (select ttt from students3)
                      ))) as subq_0
          on (null <=
-- 2107719753
 (select ttt from students3)
                )
      where (null >=
-- 186237473
 subq_0.c10) 
        or (ref_0.student_id is NULL)) as subq_1
where subq_1.c2 is not NULL