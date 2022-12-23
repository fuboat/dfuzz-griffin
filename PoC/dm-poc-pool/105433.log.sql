WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6
  from 
    (select distinct 
          case when ((EXISTS (
                  select  
                      ref_0.student_id as c0, 
                      ref_1.student_id as c1, 
                      (select student_id from students)
                         as c2, 
                      ref_0.student_id2 as c3, 
                      (select student_id2 from students)
                         as c4, 
                      ref_0.student_id as c5
                    from 
                      students as ref_1
                    where (ref_1.student_id2 LIKE
-- 481387902
 ref_0.student_id) 
                      or ((((1=1)) 
                          and ((1=1))) 
                        and ((1=1))))) 
                and (ref_0.student_id2 LIKE
-- 481387902
 ref_0.student_id)) 
              and (ref_0.student_id ==
-- 2063762111
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id is NULL) as subq_0
  where (cast(null as DOUBLE) MOD
-- 1135386147
 subq_0.c0) 
    and (subq_0.c0 >
-- 270617569
 subq_0.c0))
select  
    subq_1.c6 as c0, 
    cast(coalesce(subq_1.c0,
      subq_1.c0) as DOUBLE) as c1, 
    subq_1.c3 as c2, 
    subq_1.c6 as c3, 
    subq_1.c2 as c4, 
    cast(coalesce(subq_1.c0,
      subq_1.c0) as DOUBLE) as c5, 
    subq_1.c2 as c6, 
    subq_1.c1 as c7, 
    subq_1.c0 as c8, 
    subq_1.c5 as c9, 
    subq_1.c2 as c10, 
    subq_1.c6 as c11, 
    subq_1.c2 as c12, 
    4 as c13, 
    subq_1.c2 as c14, 
    subq_1.c0 as c15, 
    subq_1.c4 as c16, 
    subq_1.c2 as c17
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id2 as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id2 as c4, 
          ref_2.student_id as c5, 
          (select student_id2 from students)
             as c6
        from 
          students as ref_2
        where (ref_2.student_id <>
-- 1460674641
 ref_2.student_id) 
          or (EXISTS (
            select  
                ref_3.c5 as c0, 
                ref_3.c5 as c1, 
                ref_2.student_id2 as c2, 
                ref_4.student_id2 as c3, 
                (select student_id from students)
                   as c4
              from 
                jennifer_0 as ref_3
                  inner join students as ref_4
                  on ((ref_2.student_id is NULL) 
                      and (ref_3.c6 =
-- 1607967721
 ref_4.student_id))
              where 67 is NULL))) as subq_1
  where subq_1.c5 ==
-- 2063762111
 subq_1.c5
