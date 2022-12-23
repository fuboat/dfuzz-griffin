WITH 
jennifer_0 AS (select  
    (select student_id2 from students)
       as c0
  from 
    (select  
          case when ((EXISTS (
                  select  
                      ref_0.student_id2 as c0, 
                      ref_1.student_id as c1, 
                      ref_0.student_id as c2, 
                      ref_0.student_id as c3, 
                      ref_0.student_id2 as c4, 
                      ref_1.student_id as c5, 
                      ref_1.student_id2 as c6, 
                      ref_0.student_id as c7, 
                      ref_1.student_id as c8, 
                      ref_1.student_id as c9, 
                      ref_0.student_id as c10
                    from 
                      students as ref_1
                    where ((select student_id from students)
                           LIKE
-- 558490433
 ref_1.student_id2) 
                      or ((ref_1.student_id >=
-- 1366511134
 ref_0.student_id) 
                        or (((1=1)) 
                          or (ref_1.student_id >
-- 181814414
 ref_0.student_id))))) 
                and (ref_0.student_id <=
-- 1951841513
 ref_0.student_id)) 
              or (ref_0.student_id <
-- 503320171
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where (ref_0.student_id ==
-- 699780395
 cast(null as DOUBLE)) 
          or (ref_0.student_id2 LIKE
-- 2032860544
 ref_0.student_id)) as subq_0
  where (subq_0.c0 <>
-- 1454224134
 subq_0.c0) 
    or (subq_0.c0 MOD
-- 983445993
 subq_0.c0))
select  
    subq_1.c1 as c0, 
    ROUND
-- 456253263
(
      cast(cast(null as TEXT) as TEXT),
      cast(subq_1.c1 as DOUBLE)) as c1
  from 
    (select  
          ref_8.student_id as c0, 
          ref_3.student_id as c1, 
          100 as c2
        from 
          students as ref_2
                inner join students as ref_3
                on (ref_2.student_id2 LIKE
-- 2032860544
 ref_2.student_id)
              left join students as ref_4
              on ((EXISTS (
                    select  
                        ref_2.student_id2 as c0, 
                        ref_3.student_id2 as c1, 
                        ref_2.student_id as c2
                      from 
                        students as ref_5
                      where (select student_id from students)
                           LIKE
-- 558490433
 ref_4.student_id2)) 
                  or (EXISTS (
                    select  
                        (select student_id2 from students)
                           as c0, 
                        ref_6.c0 as c1
                      from 
                        jennifer_0 as ref_6
                      where (select student_id from students)
                           MOD
-- 983445993
 ref_4.student_id)))
            left join students as ref_7
                right join students as ref_8
                on (cast(null as DOUBLE) !=
-- 2071711613
 ref_7.student_id)
              inner join students as ref_9
              on ((ref_7.student_id is not NULL) 
                  or (ref_9.student_id2 is not NULL))
            on (((1=1)) 
                and ((ref_3.student_id !=
-- 2071711613
 ref_8.student_id) 
                  or (ref_4.student_id <>
-- 1454224134
 ref_4.student_id)))
        where cast(coalesce(ref_3.student_id,
            ref_7.student_id) as DOUBLE) >=
-- 1366511134
 ref_2.student_id) as subq_1
  where subq_1.c0 ==
-- 699780395
 subq_1.c0
