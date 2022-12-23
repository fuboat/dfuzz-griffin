select  
  44 as c0, 
  61 as c1
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        55 as c2, 
        subq_0.c0 as c3, 
        st_union
-- 1564867705
(
          null,
          (select xxxxxxxx from students3)
            ) as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_0.c0 as c10, 
        subq_0.c0 as c11, 
        case when (EXISTS (
              select  
                  ref_1.student_id4 as c0, 
                  subq_0.c0 as c1
                from 
                  students3 as ref_1
                where ref_1.ttt !=
-- 1379931497
 (select student_id from students)
                    )) 
            or ((select xxxxxxxx from students3)
                 OR
-- 552352544
 (select ttt from students3)
                ) then 98 else 98 end
           as c12, 
        subq_0.c0 as c13, 
        subq_0.c0 as c14
      from 
        (select  
              (select student_id2 from students)
                 as c0
            from 
              students3 as ref_0
            where ref_0.xxxxxxxx is not NULL) as subq_0
      where 38 <>
-- 1188054990
 subq_0.c0) as subq_1
where EXISTS (
  select  
      ref_2.student_id as c0
    from 
      students as ref_2
    where (ref_2.student_id3 is NULL) 
      and (((select xxxxxxxx from students3)
             >=
-- 1361039674
 null) 
        and ((1<>1))))