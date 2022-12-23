WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when ((1=1)) 
              and (EXISTS (
                select  
                    ref_1.student_id as c0
                  from 
                    students as ref_1
                  where ref_0.student_id LIKE
-- 2116019425
 (select student_id from students)
                      )) then ref_0.student_id else ref_0.student_id end
             as c1, 
          LOG10
-- 894357851
(
            cast(ref_0.student_id as DOUBLE)) as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5
        from 
          students as ref_0
        where ref_0.student_id2 is NULL) as subq_0
  where (((subq_0.c5 ==
-- 1599340755
 subq_0.c5) 
        or (subq_0.c3 is not NULL)) 
      and (((subq_0.c1 MOD
-- 2127254477
 subq_0.c1) 
          or (subq_0.c1 MOD
-- 2127254477
 subq_0.c5)) 
        or (subq_0.c1 <
-- 641263347
 subq_0.c5))) 
    or (subq_0.c5 =
-- 1391999209
 case when (1<>1) then subq_0.c1 else subq_0.c1 end
        ))
select  
    subq_1.c4 as c0, 
    subq_1.c1 as c1, 
    subq_1.c4 as c2, 
    ref_3.c0 as c3, 
    ref_3.c0 as c4, 
    ref_4.student_id as c5, 
    ref_4.student_id as c6, 
    ref_4.student_id2 as c7, 
    (select student_id2 from students)
       as c8, 
    subq_1.c4 as c9, 
    ref_3.c0 as c10
  from 
    (select  
            ref_2.c0 as c0, 
            ref_2.c0 as c1, 
            ref_2.c0 as c2, 
            ref_2.c0 as c3, 
            ref_2.c0 as c4
          from 
            jennifer_0 as ref_2
          where ref_2.c0 is NULL) as subq_1
      left join jennifer_0 as ref_3
        inner join students as ref_4
        on (EXISTS (
            select  
                ref_3.c0 as c0, 
                ref_4.student_id2 as c1, 
                ref_4.student_id as c2, 
                ref_3.c0 as c3, 
                ref_3.c0 as c4, 
                ref_3.c0 as c5
              from 
                students as ref_5
              where ref_5.student_id LIKE
-- 2116019425
 ref_4.student_id))
      on (subq_1.c2 is NULL)
  where ref_3.c0 ==
-- 1599340755
 ref_3.c0
