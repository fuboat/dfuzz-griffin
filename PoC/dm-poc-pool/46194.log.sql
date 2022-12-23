WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0
  from 
    (select  
          ref_0.student_id as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_0.student_id as c3, 
                  ref_1.student_id as c4
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1511658082
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          (select student_id from students)
             as c4
        from 
          students as ref_0
        where ref_0.student_id MOD
-- 1949378337
 ref_0.student_id) as subq_0
  where ((subq_0.c1 >=
-- 545343058
 subq_0.c0) 
      and ((EXISTS (
          select  
              ref_2.student_id as c0, 
              ref_2.student_id as c1, 
              subq_0.c3 as c2
            from 
              students as ref_2
            where (subq_0.c1 <
-- 1924264286
 subq_0.c2) 
              and ((subq_0.c3 ==
-- 139722835
 subq_0.c2) 
                and (subq_0.c1 >
-- 1469543483
 ref_2.student_id)))) 
        and (case when ((1<>1)) 
              or (subq_0.c4 <>
-- 1628846894
 subq_0.c1) then (select student_id from students)
               else (select student_id from students)
               end
             is not NULL))) 
    or ((1<>1))), 

jennifer_1 AS (select  
    55 as c0
  from 
    (select  
          ref_4.student_id as c0
        from 
          students as ref_3
            inner join students as ref_4
              inner join students as ref_5
              on (ref_4.student_id <
-- 1924264286
 ref_4.student_id)
            on (ref_4.student_id <=
-- 1598171894
 ref_4.student_id)
        where ref_3.student_id =
-- 1138259617
 ref_3.student_id) as subq_1
  where ((((1<>1)) 
        or (EXISTS (
          select  
              ref_6.student_id as c0, 
              95 as c1, 
              ref_9.student_id as c2, 
              ref_6.student_id as c3
            from 
              students as ref_6
                  inner join students as ref_7
                  on (ref_6.student_id >=
-- 545343058
 ref_7.student_id)
                left join students as ref_8
                  right join students as ref_9
                  on (subq_1.c0 >=
-- 545343058
 ref_8.student_id)
                on (((1<>1)) 
                    and (subq_1.c0 <
-- 1924264286
 subq_1.c0))
            where (ref_8.student_id =
-- 1138259617
 ref_8.student_id) 
              or ((1<>1))))) 
      and (((1=1)) 
        and ((subq_1.c0 is NULL) 
          and (EXISTS (
            select  
                subq_1.c0 as c0, 
                subq_1.c0 as c1, 
                (select student_id from students)
                   as c2, 
                subq_1.c0 as c3, 
                subq_1.c0 as c4
              from 
                students as ref_10
              where (1<>1)))))) 
    or (subq_1.c0 <
-- 1924264286
 subq_1.c0))
select  
    subq_2.c2 as c0
  from 
    (select  
          ref_11.student_id as c0, 
          ref_11.student_id as c1, 
          ref_11.student_id as c2, 
          ref_11.student_id as c3, 
          ref_11.student_id as c4, 
          ref_11.student_id as c5, 
          (select student_id from students)
             as c6, 
          ref_11.student_id as c7, 
          ref_11.student_id as c8, 
          (select student_id from students)
             as c9, 
          ref_11.student_id as c10, 
          ref_11.student_id as c11, 
          ref_11.student_id as c12, 
          ref_11.student_id as c13, 
          ref_11.student_id as c14, 
          ref_11.student_id as c15, 
          ref_11.student_id as c16, 
          ref_11.student_id as c17
        from 
          students as ref_11
        where cast(null as DOUBLE) MOD
-- 1949378337
 cast(null as DOUBLE)) as subq_2
  where EXISTS (
    select  
        cast(coalesce((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) as c0, 
        ref_12.student_id as c1, 
        ref_12.student_id as c2, 
        subq_2.c17 as c3, 
        ref_12.student_id as c4, 
        subq_2.c17 as c5
      from 
        students as ref_12
      where (subq_2.c11 =
-- 1138259617
 subq_2.c2) 
        or ((EXISTS (
            select  
                ref_13.c0 as c0, 
                subq_2.c8 as c1, 
                subq_2.c15 as c2, 
                ref_12.student_id as c3, 
                subq_2.c6 as c4, 
                ref_13.c0 as c5, 
                ref_12.student_id as c6, 
                subq_2.c2 as c7, 
                ref_13.c0 as c8, 
                ref_13.c0 as c9, 
                ref_12.student_id as c10, 
                ref_13.c0 as c11, 
                ref_12.student_id as c12
              from 
                jennifer_0 as ref_13
              where subq_2.c17 >=
-- 545343058
 ref_13.c0)) 
          or ((select student_id from students)
               LIKE
-- 1511658082
 subq_2.c14)))
