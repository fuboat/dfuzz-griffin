WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2, 
    cast(coalesce(cast(coalesce(subq_0.c0,
        subq_0.c0) as TEXT),
      subq_0.c0) as TEXT) as c3, 
    subq_0.c0 as c4
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_1.student_id2 as c1
                from 
                  students as ref_1
                where (ref_1.student_id2 LIKE
-- 1617677550
 ref_1.student_id2) 
                  and (ref_0.student_id2 LIKE
-- 63603166
 (select student_id from students)
                      )) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where ref_0.student_id2 is NULL) as subq_0
  where ((cast(null as DOUBLE) <=
-- 1618012450
 (select student_id from students)
          ) 
      or (subq_0.c0 is NULL)) 
    and ((((select student_id2 from students)
             LIKE
-- 63603166
 case when (((select student_id from students)
                     =
-- 1228964479
 cast(null as DOUBLE)) 
                or ((1<>1))) 
              or (subq_0.c1 LIKE
-- 63603166
 (select student_id from students)
                  ) then (select student_id from students)
               else (select student_id from students)
               end
            ) 
        and ((EXISTS (
            select  
                ref_2.student_id2 as c0, 
                ref_2.student_id as c1, 
                ref_2.student_id2 as c2, 
                subq_0.c0 as c3, 
                ref_2.student_id as c4, 
                subq_0.c1 as c5, 
                ref_2.student_id as c6, 
                ref_2.student_id as c7, 
                ref_2.student_id2 as c8, 
                ref_2.student_id as c9, 
                subq_0.c0 as c10, 
                subq_0.c1 as c11, 
                ref_2.student_id as c12, 
                ref_2.student_id2 as c13, 
                ref_2.student_id as c14
              from 
                students as ref_2
              where (subq_0.c1 LIKE
-- 1617677550
 ref_2.student_id2) 
                and ((ref_2.student_id LIKE
-- 931908009
 ref_2.student_id) 
                  and ((1<>1))))) 
          and ((select student_id from students)
               ==
-- 63345929
 (select student_id from students)
              ))) 
      and ((select student_id from students)
           MOD
-- 852506444
 cast(coalesce(cast(null as DOUBLE),
          cast(null as DOUBLE)) as DOUBLE))))
select  
    subq_1.c1 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c1 as c4, 
    subq_1.c0 as c5
  from 
    (select  
          cast(coalesce(ref_4.c2,
            ref_4.c1) as TEXT) as c0, 
          ref_4.c4 as c1
        from 
          jennifer_0 as ref_3
              inner join jennifer_0 as ref_4
              on (EXISTS (
                  select  
                      8 as c0, 
                      ref_5.student_id2 as c1, 
                      ref_5.student_id as c2, 
                      ref_3.c4 as c3, 
                      ref_3.c2 as c4, 
                      ref_3.c0 as c5, 
                      ref_3.c0 as c6, 
                      (select student_id2 from students)
                         as c7
                    from 
                      students as ref_5
                    where (1=1)))
            right join students as ref_6
            on ((ref_6.student_id <=
-- 1618012450
 ref_6.student_id) 
                and ((1<>1)))
        where (1<>1)) as subq_1
  where cast(null as DOUBLE) <=
-- 1618012450
 case when subq_1.c0 LIKE
-- 63603166
 cast(null as DOUBLE) then OCTET_LENGTH
-- 627383727
(
        cast(subq_1.c1 as TEXT)) else OCTET_LENGTH
-- 627383727
(
        cast(subq_1.c1 as TEXT)) end
      
