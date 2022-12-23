WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    (select student_id from students)
       as c1
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          case when (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_0.student_id2 as c1, 
                    ref_1.student_id2 as c2, 
                    ref_0.student_id as c3, 
                    ref_1.student_id2 as c4
                  from 
                    students as ref_1
                  where ref_0.student_id2 LIKE
-- 1439516859
 ref_0.student_id2)) 
              or (ref_0.student_id <=
-- 448114251
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c2, 
          ref_0.student_id2 as c3
        from 
          students as ref_0
        where (select student_id2 from students)
             LIKE
-- 1439516859
 ref_0.student_id2) as subq_0
  where cast(coalesce(subq_0.c2,
      case when subq_0.c1 LIKE
-- 1014708784
 subq_0.c2 then subq_0.c2 else subq_0.c2 end
        ) as DOUBLE) =
-- 1301634171
 subq_0.c2)
select  
    subq_1.c1 as c0, 
    subq_1.c0 as c1, 
    subq_1.c1 as c2, 
    subq_1.c3 as c3, 
    subq_1.c2 as c4, 
    subq_1.c3 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id as c2, 
          ref_4.student_id as c3
        from 
          students as ref_2
              right join jennifer_0 as ref_3
              on (ref_3.c0 is not NULL)
            inner join students as ref_4
            on (ref_2.student_id is not NULL)
        where case when ((EXISTS (
                  select  
                      70 as c0, 
                      ref_4.student_id2 as c1, 
                      ref_5.c1 as c2, 
                      ref_4.student_id as c3
                    from 
                      jennifer_0 as ref_5
                    where ref_5.c0 <
-- 220136823
 ref_4.student_id)) 
                and (ref_4.student_id2 LIKE
-- 1439516859
 ref_4.student_id2)) 
              and (ref_3.c0 >=
-- 402883341
 ref_4.student_id) then ref_3.c0 else ref_3.c0 end
             MOD
-- 1867682178
 ref_2.student_id) as subq_1
  where subq_1.c1 >=
-- 402883341
 cast(null as DOUBLE)
