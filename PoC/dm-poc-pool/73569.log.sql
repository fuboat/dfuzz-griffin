WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c8 as c1, 
    CHAR
-- 1002547689
(
      cast(subq_0.c7 as DOUBLE)) as c2, 
    subq_0.c9 as c3, 
    (select student_id from students)
       as c4, 
    subq_0.c10 as c5, 
    subq_0.c4 as c6, 
    subq_0.c3 as c7, 
    subq_0.c0 as c8
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_2.student_id2 as c1, 
          ref_3.student_id2 as c2, 
          (select student_id from students)
             as c3, 
          ref_0.student_id2 as c4, 
          ref_2.student_id2 as c5, 
          ref_3.student_id as c6, 
          ref_3.student_id as c7, 
          ref_1.student_id as c8, 
          ref_2.student_id2 as c9, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_3.student_id as c2, 
                  ref_0.student_id2 as c3, 
                  ref_4.student_id2 as c4, 
                  ref_2.student_id as c5, 
                  ref_1.student_id2 as c6, 
                  (select student_id from students)
                     as c7, 
                  ref_3.student_id2 as c8, 
                  ref_1.student_id2 as c9, 
                  1 as c10, 
                  ref_4.student_id2 as c11, 
                  ref_1.student_id2 as c12, 
                  ref_4.student_id as c13
                from 
                  students as ref_4
                where (ref_1.student_id LIKE
-- 139373295
 ref_3.student_id) 
                  and (ref_4.student_id MOD
-- 141290804
 ref_0.student_id)) then ref_0.student_id else ref_0.student_id end
             as c10, 
          ref_2.student_id2 as c11, 
          ref_3.student_id as c12
        from 
          students as ref_0
            inner join students as ref_1
              right join students as ref_2
                left join students as ref_3
                on (ref_2.student_id <=
-- 670641527
 (select student_id from students)
                      )
              on (ref_3.student_id2 is NULL)
            on (cast(null as DOUBLE) LIKE
-- 1151209592
 ref_1.student_id2)
        where (EXISTS (
            select  
                (select student_id2 from students)
                   as c0, 
                ref_5.student_id as c1, 
                ref_1.student_id2 as c2, 
                ref_0.student_id as c3, 
                ref_2.student_id as c4, 
                ref_5.student_id2 as c5, 
                (select student_id2 from students)
                   as c6, 
                ref_0.student_id as c7, 
                ref_5.student_id2 as c8, 
                (select student_id2 from students)
                   as c9, 
                (select student_id2 from students)
                   as c10, 
                ref_1.student_id2 as c11, 
                ref_2.student_id2 as c12, 
                39 as c13, 
                ref_0.student_id as c14, 
                ref_0.student_id2 as c15
              from 
                students as ref_5
              where ref_1.student_id MOD
-- 141290804
 ref_2.student_id)) 
          and ((ref_2.student_id >
-- 1226673520
 ref_2.student_id) 
            and ((ref_1.student_id =
-- 121806221
 ref_3.student_id) 
              and (ref_2.student_id ==
-- 2083782839
 ref_0.student_id)))) as subq_0
  where (subq_0.c10 >
-- 1226673520
 subq_0.c10) 
    and ((subq_0.c10 MOD
-- 141290804
 subq_0.c10) 
      or (subq_0.c7 >=
-- 1743906909
 subq_0.c3)))
select  
    74 as c0, 
    subq_1.c1 as c1, 
    subq_1.c3 as c2, 
    subq_1.c0 as c3
  from 
    (select  
          ref_8.student_id as c0, 
          ref_9.student_id2 as c1, 
          ref_9.student_id2 as c2, 
          ref_7.c4 as c3, 
          ref_7.c7 as c4, 
          ref_7.c7 as c5, 
          ref_9.student_id2 as c6
        from 
          jennifer_0 as ref_6
            inner join jennifer_0 as ref_7
              inner join students as ref_8
                right join students as ref_9
                on (ref_8.student_id2 LIKE
-- 711596411
 ref_9.student_id2)
              on (ref_7.c7 is NULL)
            on (ref_7.c5 =
-- 121806221
 ref_6.c5)
        where EXISTS (
          select  
              ref_10.student_id as c0, 
              ref_9.student_id2 as c1, 
              ref_10.student_id2 as c2
            from 
              students as ref_10
            where (ref_6.c1 is NULL) 
              and (ref_9.student_id is NULL))) as subq_1
  where subq_1.c4 is not NULL
