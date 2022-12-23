WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    subq_0.c2 as c2, 
    LTRIM
-- 763697247
(
      cast(subq_0.c0 as TEXT),
      cast((select student_id from students)
         as DOUBLE)) as c3, 
    subq_0.c2 as c4
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_0.student_id2 as c1, 
                  ref_1.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id as c4, 
                  ref_1.student_id2 as c5
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 126769166
 ref_0.student_id2) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where case when (1=1) then ref_0.student_id else ref_0.student_id end
             <>
-- 1704858606
 ref_0.student_id) as subq_0
  where ((subq_0.c1 <>
-- 1704858606
 subq_0.c1) 
      and ((1=1))) 
    and (EXISTS (
      select  
          ref_2.student_id as c0, 
          subq_0.c1 as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3, 
          ref_2.student_id2 as c4, 
          subq_0.c0 as c5, 
          subq_0.c2 as c6, 
          subq_0.c2 as c7
        from 
          students as ref_2
        where subq_0.c0 LIKE
-- 1336720835
 (select student_id from students)
            )))
select  
    subq_2.c0 as c0, 
    case when subq_2.c2 is NULL then subq_1.c8 else subq_1.c8 end
       as c1
  from 
    students as ref_3
        inner join (select  
              ref_4.student_id2 as c0, 
              ref_4.student_id2 as c1, 
              ref_4.student_id as c2, 
              ref_4.student_id as c3, 
              ref_4.student_id as c4, 
              ref_4.student_id as c5, 
              ref_4.student_id2 as c6, 
              ref_4.student_id2 as c7, 
              ref_4.student_id2 as c8, 
              ref_4.student_id2 as c9, 
              ref_4.student_id as c10, 
              ref_4.student_id as c11, 
              ref_4.student_id2 as c12, 
              ref_4.student_id2 as c13
            from 
              students as ref_4
            where (1<>1)) as subq_1
        on (subq_1.c10 LIKE
-- 126769166
 subq_1.c1)
      inner join (select  
            ref_6.student_id2 as c0, 
            (select student_id from students)
               as c1, 
            ref_5.c2 as c2
          from 
            jennifer_0 as ref_5
              inner join students as ref_6
              on (ref_5.c4 <>
-- 1704858606
 ref_5.c2)
          where ref_5.c1 <=
-- 1774700216
 ref_5.c2) as subq_2
      on (((subq_1.c3 <=
-- 1774700216
 subq_1.c3) 
            or ((ref_3.student_id MOD
-- 1016300961
 (select student_id from students)
                  ) 
              and (((1=1)) 
                and (((1=1)) 
                  and ((1<>1)))))) 
          and ((1=1)))
  where (1=1)
