select  
  REVERSE
-- 1659239833
(
    cast((select student_id2 from students)
       as TEXT)) as c0
from 
  (select  
            ref_1.student_id as c0
          from 
            students as ref_0
              right join students as ref_1
                right join students as ref_2
                on (ref_2.student_id <
-- 700287639
 ref_1.student_id)
              on (cast(null as DOUBLE) <=
-- 102524643
 ref_0.student_id)
          where (ref_0.student_id is NULL) 
            or (((select student_id2 from students)
                   is not NULL) 
              or ((select student_id2 from students)
                   is NULL))) as subq_0
      left join (select  
            51 as c0
          from 
            students as ref_3
          where (1=1)) as subq_1
      on (((subq_0.c0 LIKE
-- 1623804486
 cast(null as TEXT)) 
            and (subq_1.c0 is not NULL)) 
          or ((1<>1)))
    right join (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id as c2, 
          ref_4.student_id2 as c3, 
          ref_4.student_id as c4, 
          ref_4.student_id as c5, 
          ref_4.student_id as c6, 
          ref_4.student_id2 as c7
        from 
          students as ref_4
        where ref_4.student_id ==
-- 1031207394
 ref_4.student_id) as subq_2
    on (EXISTS (
        select  
            ref_9.student_id as c0, 
            subq_2.c0 as c1, 
            subq_0.c0 as c2, 
            subq_2.c0 as c3, 
            subq_0.c0 as c4
          from 
            students as ref_5
                left join students as ref_6
                on (((EXISTS (
                        select  
                            ref_7.student_id as c0, 
                            ref_6.student_id2 as c1, 
                            subq_1.c0 as c2
                          from 
                            students as ref_7
                          where EXISTS (
                            select  
                                (select student_id from students)
                                   as c0, 
                                ref_8.student_id as c1, 
                                subq_0.c0 as c2, 
                                ref_8.student_id as c3, 
                                64 as c4, 
                                subq_0.c0 as c5, 
                                ref_6.student_id2 as c6, 
                                (select student_id from students)
                                   as c7, 
                                ref_8.student_id2 as c8
                              from 
                                students as ref_8
                              where (1=1)))) 
                      or (ref_5.student_id2 LIKE
-- 110993018
 subq_2.c6)) 
                    or (((1=1)) 
                      and (ref_5.student_id !=
-- 464837581
 ref_5.student_id)))
              right join students as ref_9
              on (subq_0.c0 is not NULL)
          where subq_2.c0 LIKE
-- 110993018
 subq_2.c1))
where (((subq_2.c5 LIKE
-- 2145854098
 subq_2.c1) 
      and ((case when (1<>1) then subq_2.c6 else subq_2.c6 end
             <
-- 700287639
 subq_0.c0) 
        and ((subq_2.c3 LIKE
-- 2131058752
 subq_2.c7) 
          and (subq_2.c6 <>
-- 1764892438
 subq_2.c4)))) 
    and (subq_2.c5 <=
-- 102524643
 subq_2.c1)) 
  and ((subq_2.c5 !=
-- 464837581
 subq_2.c5) 
    or (cast(coalesce(subq_0.c0,
        subq_0.c0) as DOUBLE) <>
-- 1764892438
 case when cast(null as DOUBLE) >=
-- 707184680
 subq_2.c2 then subq_2.c4 else subq_2.c4 end
        ))