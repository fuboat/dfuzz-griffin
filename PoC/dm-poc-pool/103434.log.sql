WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1, 
    subq_0.c2 as c2, 
    case when subq_0.c1 ==
-- 2014126950
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
       as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    (select student_id from students)
       as c8, 
    subq_0.c2 as c9, 
    subq_0.c0 as c10, 
    subq_0.c1 as c11
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_0.student_id2 as c1, 
                  ref_0.student_id2 as c2
                from 
                  students as ref_1
                where ref_0.student_id2 LIKE
-- 1189256387
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c1, 
          (select student_id from students)
             as c2
        from 
          students as ref_0
        where (select student_id from students)
             is not NULL) as subq_0
  where (subq_0.c1 <
-- 243444543
 subq_0.c1) 
    and (case when subq_0.c2 !=
-- 693866392
 subq_0.c2 then subq_0.c1 else subq_0.c1 end
         LIKE
-- 890060908
 subq_0.c0))
select  
    subq_1.c2 as c0, 
    (select student_id from students)
       as c1, 
    cast(coalesce(case when ref_4.c11 <
-- 243444543
 ref_4.c0 then ref_2.c1 else ref_2.c1 end
        ,
      ref_4.c4) as TEXT) as c2, 
    subq_1.c3 as c3
  from 
    jennifer_0 as ref_2
        right join (select  
              ref_3.student_id2 as c0, 
              ref_3.student_id2 as c1, 
              ref_3.student_id2 as c2, 
              ref_3.student_id as c3, 
              ref_3.student_id as c4
            from 
              students as ref_3
            where (1<>1)) as subq_1
        on (ref_2.c4 is NULL)
      left join jennifer_0 as ref_4
      on ((1<>1))
  where (subq_1.c4 >
-- 228698447
 ref_4.c2) 
    or (ref_2.c8 <>
-- 159897004
 ref_4.c9)
