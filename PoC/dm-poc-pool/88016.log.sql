WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    (select student_id2 from students)
       as c8, 
    subq_0.c0 as c9
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  17 as c1, 
                  ref_1.student_id2 as c2, 
                  ref_0.student_id2 as c3, 
                  ref_1.student_id2 as c4, 
                  ref_1.student_id2 as c5, 
                  (select student_id from students)
                     as c6, 
                  (select student_id from students)
                     as c7, 
                  ref_0.student_id2 as c8, 
                  ref_0.student_id2 as c9, 
                  ref_1.student_id2 as c10, 
                  ref_1.student_id2 as c11, 
                  ref_0.student_id2 as c12, 
                  ref_0.student_id2 as c13, 
                  (select student_id from students)
                     as c14
                from 
                  students as ref_1
                where (select student_id2 from students)
                     LIKE
-- 780157723
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id <=
-- 670641527
 ref_0.student_id) as subq_0
  where (EXISTS (
      select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id2 as c3, 
          subq_0.c0 as c4, 
          ref_2.student_id as c5
        from 
          students as ref_2
        where case when (subq_0.c0 is not NULL) 
              and (ref_2.student_id <>
-- 1147772807
 subq_0.c0) then ref_2.student_id else ref_2.student_id end
             is not NULL)) 
    or (((((1=1)) 
          or (cast(null as DOUBLE) ==
-- 2083782839
 subq_0.c0)) 
        and ((select student_id from students)
             >
-- 1226673520
 subq_0.c0)) 
      and ((subq_0.c0 !=
-- 1739824806
 subq_0.c0) 
        and ((1<>1))))), 

jennifer_1 AS (select  
    subq_2.c3 as c0, 
    subq_2.c2 as c1, 
    subq_2.c5 as c2, 
    subq_2.c4 as c3, 
    subq_2.c1 as c4, 
    subq_2.c1 as c5, 
    subq_2.c5 as c6, 
    subq_2.c3 as c7, 
    subq_2.c1 as c8
  from 
    (select  
          subq_1.c0 as c0, 
          subq_1.c0 as c1, 
          (select student_id from students)
             as c2, 
          31 as c3, 
          (select student_id2 from students)
             as c4, 
          subq_1.c0 as c5, 
          subq_1.c0 as c6, 
          subq_1.c0 as c7
        from 
          (select  
                ref_3.student_id2 as c0
              from 
                students as ref_3
              where ref_3.student_id LIKE
-- 1151209592
 ref_3.student_id2) as subq_1
        where (cast(null as DOUBLE) MOD
-- 141290804
 (select student_id from students)
              ) 
          or (EXISTS (
            select  
                ref_4.student_id as c0
              from 
                students as ref_4
              where ref_4.student_id2 LIKE
-- 711596411
 ref_4.student_id2))) as subq_2
  where subq_2.c1 LIKE
-- 711596411
 subq_2.c4), 

jennifer_2 AS (select  
    subq_3.c0 as c0, 
    REPLICATE
-- 1731417238
(
      cast(subq_3.c2 as TEXT),
      cast(subq_3.c0 as DOUBLE)) as c1, 
    subq_3.c1 as c2, 
    subq_3.c1 as c3
  from 
    (select  
          ref_5.student_id as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id2 as c2
        from 
          students as ref_5
            inner join students as ref_6
            on (ref_5.student_id LIKE
-- 1151209592
 ref_6.student_id2)
        where (ref_6.student_id <=
-- 670641527
 ref_5.student_id) 
          and (EXISTS (
            select  
                ref_6.student_id as c0, 
                ref_7.student_id as c1, 
                ref_5.student_id as c2
              from 
                students as ref_7
              where ref_6.student_id2 LIKE
-- 780157723
 ref_7.student_id))) as subq_3
  where (select student_id from students)
       !=
-- 1739824806
 subq_3.c0)
select  
    subq_4.c1 as c0, 
    case when subq_4.c3 =
-- 121806221
 subq_4.c4 then subq_4.c1 else subq_4.c1 end
       as c1, 
    subq_4.c0 as c2, 
    subq_4.c4 as c3, 
    subq_4.c4 as c4, 
    subq_4.c4 as c5, 
    (select student_id2 from students)
       as c6
  from 
    (select  
          ref_8.student_id2 as c0, 
          ref_8.student_id as c1, 
          ref_8.student_id2 as c2, 
          ref_8.student_id as c3, 
          ref_8.student_id as c4
        from 
          students as ref_8
        where ref_8.student_id >=
-- 1743906909
 ref_8.student_id) as subq_4
  where EXISTS (
    select  
        subq_4.c2 as c0, 
        subq_4.c3 as c1, 
        subq_4.c0 as c2, 
        (select student_id2 from students)
           as c3, 
        CONCAT_WS
-- 6681648
(
          cast(ref_9.c8 as TEXT),
          cast(case when ref_9.c5 >
-- 1226673520
 (select student_id from students)
                 then subq_4.c2 else subq_4.c2 end
             as TEXT)) as c4
      from 
        jennifer_0 as ref_9
      where cast(coalesce(ref_9.c3,
          ref_9.c4) as DOUBLE) LIKE
-- 139373295
 ref_9.c4)
