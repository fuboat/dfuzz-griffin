select  
  subq_0.c3 as c0, 
  subq_0.c0 as c1, 
  subq_0.c3 as c2, 
  subq_0.c1 as c3, 
  subq_0.c3 as c4, 
  subq_0.c2 as c5, 
  35 as c6, 
  subq_0.c1 as c7, 
  subq_0.c2 as c8
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id as c1, 
        ref_0.student_id2 as c2, 
        ref_0.student_id as c3
      from 
        students as ref_0
      where ref_0.student_id2 LIKE
-- 650376838
 ref_0.student_id) as subq_0
where ((subq_0.c3 <>
-- 2052854602
 subq_0.c1) 
    and (((subq_0.c3 ==
-- 299872531
 subq_0.c3) 
        and (EXISTS (
          select  
              ref_3.student_id2 as c0, 
              ref_1.student_id2 as c1, 
              ref_3.student_id as c2, 
              ref_2.student_id2 as c3, 
              ref_2.student_id as c4, 
              73 as c5, 
              ref_2.student_id as c6, 
              ref_2.student_id as c7
            from 
              students as ref_1
                  inner join students as ref_2
                  on (ref_2.student_id ==
-- 299872531
 cast(null as DOUBLE))
                inner join students as ref_3
                on (EXISTS (
                    select  
                        ref_2.student_id as c0, 
                        ref_3.student_id as c1, 
                        ref_2.student_id2 as c2, 
                        ref_3.student_id as c3, 
                        74 as c4, 
                        ref_1.student_id2 as c5, 
                        subq_0.c2 as c6, 
                        ref_3.student_id2 as c7
                      from 
                        students as ref_4
                      where subq_0.c3 !=
-- 829056151
 subq_0.c3))
            where ref_2.student_id ==
-- 299872531
 ref_3.student_id))) 
      or ((1<>1)))) 
  or (((subq_0.c1 =
-- 195958573
 subq_0.c1) 
      or ((case when subq_0.c1 =
-- 195958573
 subq_0.c3 then subq_0.c1 else subq_0.c1 end
             >=
-- 498900178
 subq_0.c3) 
        and (EXISTS (
          select  
              subq_0.c2 as c0, 
              9 as c1, 
              ref_5.student_id2 as c2, 
              (select student_id2 from students)
                 as c3, 
              subq_0.c2 as c4, 
              (select student_id from students)
                 as c5, 
              subq_0.c2 as c6, 
              subq_0.c3 as c7, 
              subq_0.c0 as c8, 
              98 as c9, 
              subq_0.c0 as c10, 
              subq_0.c1 as c11, 
              subq_0.c3 as c12, 
              (select student_id from students)
                 as c13, 
              subq_0.c1 as c14, 
              subq_0.c3 as c15, 
              ref_5.student_id as c16, 
              46 as c17
            from 
              students as ref_5
            where (((((select student_id from students)
                         <
-- 2008572202
 cast(null as DOUBLE)) 
                    or (subq_0.c3 >=
-- 498900178
 subq_0.c3)) 
                  or ((EXISTS (
                      select  
                          ref_6.student_id2 as c0, 
                          ref_5.student_id2 as c1, 
                          23 as c2, 
                          ref_6.student_id as c3, 
                          ref_5.student_id2 as c4, 
                          ref_5.student_id as c5, 
                          (select student_id from students)
                             as c6, 
                          subq_0.c1 as c7
                        from 
                          students as ref_6
                        where (ref_5.student_id >=
-- 498900178
 ref_5.student_id) 
                          and (subq_0.c2 is NULL))) 
                    and ((subq_0.c3 <
-- 2008572202
 subq_0.c1) 
                      or ((1<>1))))) 
                and (subq_0.c3 is not NULL)) 
              and ((select student_id2 from students)
                   is not NULL))))) 
    and ((subq_0.c1 MOD
-- 2093428923
 subq_0.c3) 
      and (((EXISTS (
            select  
                ref_7.student_id2 as c0, 
                49 as c1, 
                ref_7.student_id2 as c2, 
                ref_7.student_id as c3
              from 
                students as ref_7
              where (((select student_id from students)
                       is NULL) 
                  or ((select student_id from students)
                       is not NULL)) 
                or ((select student_id from students)
                     =
-- 195958573
 ref_7.student_id))) 
          or (subq_0.c0 is not NULL)) 
        or (subq_0.c1 LIKE
-- 369618236
 subq_0.c2))))