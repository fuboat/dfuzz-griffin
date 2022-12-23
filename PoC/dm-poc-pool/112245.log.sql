WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id as c2
                from 
                  students as ref_1
                where ref_1.student_id2 LIKE
-- 1371195941
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id2 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.student_id2 as c3
        from 
          students as ref_0
        where (cast(null as DOUBLE) =
-- 25314788
 ref_0.student_id) 
          and (ref_0.student_id >=
-- 869635587
 ref_0.student_id)) as subq_0
  where NULLIF
-- 298200077
(
      cast(subq_0.c0 as DOUBLE),
      cast(subq_0.c0 as DOUBLE)) >
-- 1262129793
 cast(coalesce(subq_0.c0,
      subq_0.c0) as DOUBLE))
select  
    subq_1.c2 as c0, 
    subq_1.c0 as c1, 
    subq_1.c2 as c2, 
    REPEAT
-- 1914635591
(
      cast((select student_id2 from students)
         as TEXT),
      cast(subq_1.c0 as DOUBLE)) as c3, 
    (select student_id from students)
       as c4, 
    subq_1.c2 as c5
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id2 as c2
        from 
          students as ref_2
        where (((select student_id from students)
                 LIKE
-- 1243128425
 ref_2.student_id2) 
            or (EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  ref_3.student_id as c1
                from 
                  students as ref_3
                where ref_3.student_id <
-- 1794027639
 ref_3.student_id))) 
          and (ref_2.student_id is not NULL)) as subq_1
  where EXISTS (
    select  
        ref_5.student_id2 as c0, 
        ref_4.student_id2 as c1, 
        25 as c2
      from 
        students as ref_4
            left join students as ref_5
            on (ref_4.student_id MOD
-- 203684112
 ref_4.student_id)
          right join jennifer_0 as ref_6
          on ((select student_id from students)
                 ==
-- 1299707540
 cast(null as DOUBLE))
      where ((1=1)) 
        or (ref_5.student_id2 is NULL))
