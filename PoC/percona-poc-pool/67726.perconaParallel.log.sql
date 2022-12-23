select  
  subq_1.c1 as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c1 as c1, 
        subq_0.c1 as c2, 
        subq_0.c1 as c3, 
        subq_0.c1 as c4, 
        subq_0.c1 as c5, 
        case when EXISTS (
            select  
                ref_2.student_id as c0, 
                ref_3.student_id as c1, 
                subq_0.c0 as c2, 
                ref_3.student_id2 as c3, 
                subq_0.c0 as c4
              from 
                students as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id3 = ref_3.student_id )
              where (ref_3.student_id |
-- 748526432
 (select xxxxxxxx from students3)
                    ) 
                and (ref_3.student_id3 >
-- 1693982625
 ref_3.student_id2)) then (select student_id from students)
             else (select student_id from students)
             end
           as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        (select ttt from students3)
           as c9, 
        subq_0.c1 as c10, 
        (select ttt from students3)
           as c11
      from 
        (select  
              (select student_id2 from students)
                 as c0, 
              ref_1.student_id as c1
            from 
              students3 as ref_0
                inner join students as ref_1
                on (ref_0.ttt <=
-- 998369306
 ref_0.ttt)
            where ref_1.student_id2 /
-- 1626506494
 ref_1.student_id) as subq_0
      where subq_0.c0 &
-- 1654927280
 case when subq_0.c0 !=
-- 2070564914
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) as subq_1
where (select student_id4 from students3)
     |
-- 82260806
 nullif(coalesce((select student_id4 from students3)
        ,
      subq_1.c7),
    subq_1.c2)