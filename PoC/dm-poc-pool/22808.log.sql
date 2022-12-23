WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id2 as c1, 
                  (select student_id from students)
                     as c2, 
                  ref_3.student_id2 as c3, 
                  ref_2.student_id as c4, 
                  ref_1.student_id2 as c5, 
                  ref_3.student_id2 as c6, 
                  ref_3.student_id2 as c7, 
                  ref_3.student_id as c8, 
                  (select student_id from students)
                     as c9, 
                  ref_2.student_id2 as c10, 
                  ref_0.student_id2 as c11, 
                  ref_0.student_id as c12, 
                  ref_0.student_id as c13, 
                  (select student_id2 from students)
                     as c14
                from 
                  students as ref_3
                where ref_1.student_id LIKE
-- 161493215
 (select student_id2 from students)
                    ) then ref_0.student_id else ref_0.student_id end
             as c1
        from 
          students as ref_0
            right join students as ref_1
              left join students as ref_2
              on (ref_1.student_id ==
-- 2042121133
 ref_2.student_id)
            on (ref_1.student_id is NULL)
        where ref_1.student_id is NULL) as subq_0
  where subq_0.c1 <
-- 1034543698
 case when (cast(null as DOUBLE) =
-- 1369043554
 subq_0.c1) 
        and (subq_0.c1 <>
-- 791125089
 (select student_id from students)
            ) then subq_0.c1 else subq_0.c1 end
      )
select  
    subq_1.c6 as c0, 
    subq_1.c4 as c1, 
    19 as c2, 
    subq_1.c2 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c2 as c7
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id2 as c2, 
          ref_4.student_id as c3, 
          ref_4.student_id2 as c4, 
          ref_4.student_id2 as c5, 
          (select student_id2 from students)
             as c6
        from 
          students as ref_4
        where ((cast(null as DOUBLE) <>
-- 791125089
 ref_4.student_id) 
            or (ref_4.student_id >
-- 185242480
 ref_4.student_id)) 
          and (EXISTS (
            select  
                ref_5.c0 as c0, 
                ref_4.student_id2 as c1, 
                ref_4.student_id as c2
              from 
                jennifer_0 as ref_5
              where ((1=1)) 
                and ((ref_5.c1 <
-- 1034543698
 ref_4.student_id) 
                  and ((1<>1)))))) as subq_1
  where (subq_1.c3 !=
-- 2002059187
 TRUNCATE
-- 460547410
(
        cast(subq_1.c1 as DOUBLE))) 
    and (subq_1.c5 is NULL)
