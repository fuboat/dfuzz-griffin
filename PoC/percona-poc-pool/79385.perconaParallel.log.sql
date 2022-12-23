select  
  subq_1.c7 as c0
from 
  (select  
        40 as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3, 
        case when subq_0.c0 ^
-- 1143344449
 (select ttt from students3)
               then subq_0.c0 else subq_0.c0 end
           as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        (select student_id4 from students3)
           as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                ref_3.student_id as c2, 
                ref_3.student_id3 as c3, 
                ref_3.student_id2 as c4, 
                ref_3.student_id as c5, 
                subq_0.c0 as c6, 
                ref_3.student_id2 as c7, 
                ref_3.student_id3 as c8, 
                ref_3.student_id3 as c9, 
                subq_0.c0 as c10, 
                ref_3.student_id3 as c11
              from 
                students as ref_3
              where (1<>1)) then 57 else 57 end
           as c10, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                ref_4.student_id as c2
              from 
                students as ref_4
              where null ^
-- 1996108669
 null) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           as c11, 
        subq_0.c0 as c12, 
        subq_0.c0 as c13, 
        subq_0.c0 as c14, 
        st_geomfromtext
-- 1942166268
(
          subq_0.c0) as c15, 
        subq_0.c0 as c16, 
        subq_0.c0 as c17, 
        subq_0.c0 as c18, 
        subq_0.c0 as c19, 
        subq_0.c0 as c20, 
        subq_0.c0 as c21, 
        subq_0.c0 as c22, 
        subq_0.c0 as c23
      from 
        (select  
              (select student_id from students)
                 as c0
            from 
              students as ref_0
                right join students as ref_1
                on (((ref_0.student_id LIKE
-- 1808949553
 null) 
                      or ((((1=1)) 
                          and (ref_1.student_id %
-- 313769644
 null)) 
                        and ((1<>1)))) 
                    or ((EXISTS (
                        select  
                            ref_1.student_id2 as c0
                          from 
                            students3 as ref_2
                          where (1=1))) 
                      and ((1<>1))))
            where ref_1.student_id3 is NULL) as subq_0
      where subq_0.c0 is NULL) as subq_1
where subq_1.c23 is NULL