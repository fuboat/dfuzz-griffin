WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    9 as c2, 
    subq_0.c1 as c3, 
    subq_0.c0 as c4, 
    subq_0.c1 as c5, 
    subq_0.c1 as c6, 
    subq_0.c0 as c7
  from 
    (select  
          case when ((ref_0.student_id LIKE
-- 1623804486
 ref_0.student_id2) 
                or ((cast(null as DOUBLE) <
-- 700287639
 ref_0.student_id) 
                  or ((1=1)))) 
              and (EXISTS (
                select  
                    ref_1.student_id as c0
                  from 
                    students as ref_1
                  where (ref_0.student_id2 LIKE
-- 2131058752
 ref_0.student_id2) 
                    or (cast(null as TEXT) LIKE
-- 2131058752
 ref_0.student_id2))) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where cast(null as DOUBLE) MOD
-- 493886463
 ref_0.student_id) as subq_0
  where case when subq_0.c0 LIKE
-- 2131058752
 (select student_id2 from students)
           then (select student_id from students)
         else (select student_id from students)
         end
       <>
-- 1764892438
 case when case when (1=1) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           <=
-- 102524643
 case when (select student_id from students)
               =
-- 764851988
 (select student_id from students)
               then cast(null as DOUBLE) else cast(null as DOUBLE) end
           then LOCATE
-- 566112132
(
        cast(subq_0.c0 as TEXT),
        cast(cast(null as DOUBLE) as DOUBLE)) else LOCATE
-- 566112132
(
        cast(subq_0.c0 as TEXT),
        cast(cast(null as DOUBLE) as DOUBLE)) end
      )
select  
    ref_8.c1 as c0, 
    subq_1.c0 as c1
  from 
    students as ref_2
        left join (select  
                ref_3.student_id as c0
              from 
                students as ref_3
              where ref_3.student_id <=
-- 102524643
 ref_3.student_id) as subq_1
          inner join (select  
                ref_4.c6 as c0, 
                ref_4.c0 as c1, 
                ref_4.c1 as c2
              from 
                jennifer_0 as ref_4
              where EXISTS (
                select  
                    ref_5.student_id as c0, 
                    ref_4.c5 as c1, 
                    ref_4.c5 as c2, 
                    ref_5.student_id as c3, 
                    (select student_id2 from students)
                       as c4
                  from 
                    students as ref_5
                  where ((ref_5.student_id <=
-- 102524643
 ref_5.student_id) 
                      and ((ref_5.student_id ==
-- 1031207394
 ref_5.student_id) 
                        or ((1=1)))) 
                    and (EXISTS (
                      select  
                          ref_6.student_id as c0, 
                          ref_6.student_id2 as c1, 
                          ref_6.student_id2 as c2, 
                          ref_4.c4 as c3, 
                          ref_4.c3 as c4, 
                          ref_5.student_id2 as c5, 
                          ref_4.c6 as c6, 
                          ref_6.student_id as c7, 
                          ref_6.student_id as c8, 
                          ref_6.student_id2 as c9
                        from 
                          students as ref_6
                        where ref_6.student_id is NULL)))) as subq_2
          on (((subq_1.c0 MOD
-- 493886463
 subq_1.c0) 
                and ((((1<>1)) 
                    and (subq_1.c0 is not NULL)) 
                  and (subq_1.c0 >
-- 306851320
 subq_1.c0))) 
              or (59 is not NULL))
        on (subq_1.c0 ==
-- 1031207394
 subq_1.c0)
      left join students as ref_7
          left join jennifer_0 as ref_8
            right join students as ref_9
              right join students as ref_10
              on (ref_9.student_id2 is NULL)
            on (ref_9.student_id >
-- 306851320
 ref_9.student_id)
          on (((1=1)) 
              and (ref_9.student_id2 is NULL))
        left join students as ref_11
          inner join students as ref_12
          on (ref_12.student_id >=
-- 707184680
 ref_12.student_id)
        on (ref_8.c7 is not NULL)
      on ((1<>1))
  where ref_7.student_id <=
-- 102524643
 (select student_id from students)
      
