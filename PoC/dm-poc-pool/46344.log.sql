WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id2 as c1, 
                  ref_0.student_id as c2, 
                  ref_1.student_id2 as c3, 
                  ref_1.student_id as c4, 
                  ref_0.student_id as c5, 
                  ref_0.student_id as c6, 
                  ref_1.student_id as c7, 
                  ref_0.student_id as c8, 
                  ref_1.student_id2 as c9, 
                  91 as c10, 
                  ref_0.student_id2 as c11, 
                  ref_1.student_id as c12
                from 
                  students as ref_1
                where ref_0.student_id2 LIKE
-- 1446648412
 ref_0.student_id2) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where (ref_0.student_id =
-- 1779289672
 ref_0.student_id) 
          and (cast(null as DOUBLE) =
-- 1779289672
 ref_0.student_id)) as subq_0
  where EXISTS (
    select  
        (select student_id from students)
           as c0, 
        subq_0.c0 as c1
      from 
        (select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                subq_0.c0 as c2, 
                ref_2.student_id2 as c3, 
                subq_0.c0 as c4
              from 
                students as ref_2
              where ref_2.student_id <>
-- 1000372555
 ref_2.student_id) as subq_1
          right join students as ref_3
          on (subq_1.c4 !=
-- 242588954
 subq_1.c0)
      where ((select student_id from students)
             LIKE
-- 1799560997
 cast(null as TEXT)) 
        and (subq_0.c0 >=
-- 870305000
 subq_1.c1)))
select  
    subq_2.c3 as c0, 
    case when subq_2.c7 is NULL then subq_2.c0 else subq_2.c0 end
       as c1, 
    subq_2.c3 as c2, 
    subq_2.c4 as c3, 
    subq_2.c2 as c4
  from 
    (select  
          ref_4.c0 as c0, 
          ref_4.c2 as c1, 
          ref_4.c2 as c2, 
          ref_4.c2 as c3, 
          ref_4.c0 as c4, 
          ref_4.c0 as c5, 
          ref_4.c0 as c6, 
          ref_4.c0 as c7, 
          cast(nullif(ref_4.c2,
            ref_4.c0) as DOUBLE) as c8
        from 
          jennifer_0 as ref_4
        where (((ref_4.c0 =
-- 1779289672
 ref_4.c1) 
              or (EXISTS (
                select  
                    ref_5.c0 as c0, 
                    (select student_id from students)
                       as c1, 
                    ref_4.c2 as c2, 
                    ref_4.c0 as c3, 
                    ref_5.c1 as c4, 
                    ref_4.c0 as c5, 
                    ref_4.c0 as c6, 
                    ref_4.c2 as c7
                  from 
                    jennifer_0 as ref_5
                  where EXISTS (
                    select  
                        ref_6.c0 as c0, 
                        ref_5.c0 as c1, 
                        69 as c2
                      from 
                        jennifer_0 as ref_6
                      where ref_4.c1 !=
-- 242588954
 ref_4.c2)))) 
            and ((ref_4.c1 LIKE
-- 415522325
 ref_4.c2) 
              and (ref_4.c1 <=
-- 1434322197
 ref_4.c0))) 
          and (((ref_4.c2 MOD
-- 695466127
 ref_4.c0) 
              or (ref_4.c2 MOD
-- 695466127
 ref_4.c0)) 
            and ((1<>1)))) as subq_2
  where subq_2.c8 LIKE
-- 415522325
 subq_2.c1
