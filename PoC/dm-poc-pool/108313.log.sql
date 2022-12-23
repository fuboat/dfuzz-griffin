WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2, 
    subq_0.c0 as c3, 
    cast(coalesce(subq_0.c0,
      subq_0.c0) as DOUBLE) as c4, 
    77 as c5, 
    subq_0.c1 as c6, 
    subq_0.c0 as c7, 
    subq_0.c1 as c8, 
    cast(coalesce(subq_0.c0,
      subq_0.c0) as DOUBLE) as c9, 
    subq_0.c1 as c10, 
    subq_0.c0 as c11, 
    subq_0.c1 as c12, 
    ROUND
-- 1798340127
(
      cast(subq_0.c0 as DOUBLE),
      cast((select student_id2 from students)
         as TEXT)) as c13, 
    subq_0.c1 as c14
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_0.student_id2 as c0, 
                    ref_1.student_id2 as c1, 
                    ref_1.student_id2 as c2
                  from 
                    students as ref_1
                  where (ref_0.student_id >
-- 228698447
 ref_0.student_id) 
                    and ((EXISTS (
                        select  
                            ref_0.student_id2 as c0, 
                            ref_1.student_id2 as c1
                          from 
                            students as ref_2
                          where ref_1.student_id =
-- 188043983
 ref_0.student_id)) 
                      or (ref_1.student_id2 LIKE
-- 1189256387
 ref_1.student_id)))) 
              or ((1<>1)) then ref_0.student_id else ref_0.student_id end
             as c0, 
          30 as c1
        from 
          students as ref_0
        where ref_0.student_id >=
-- 879683501
 ref_0.student_id) as subq_0
  where subq_0.c0 >
-- 228698447
 subq_0.c0), 

jennifer_1 AS (select  
    subq_2.c2 as c0, 
    subq_2.c2 as c1, 
    (select student_id2 from students)
       as c2, 
    46 as c3, 
    subq_2.c0 as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6, 
    subq_2.c1 as c7
  from 
    (select  
          subq_1.c0 as c0, 
          subq_1.c0 as c1, 
          subq_1.c1 as c2
        from 
          (select  
                (select student_id from students)
                   as c0, 
                (select student_id2 from students)
                   as c1, 
                ref_3.student_id2 as c2, 
                ref_3.student_id2 as c3
              from 
                students as ref_3
              where (1<>1)) as subq_1
        where subq_1.c0 LIKE
-- 1375552878
 subq_1.c0) as subq_2
  where subq_2.c1 !=
-- 693866392
 subq_2.c0)
select  
    subq_3.c0 as c0, 
    subq_3.c1 as c1, 
    subq_3.c3 as c2
  from 
    (select  
          ref_5.student_id2 as c0, 
          ref_4.student_id as c1, 
          (select student_id2 from students)
             as c2, 
          ref_5.student_id2 as c3
        from 
          students as ref_4
              inner join students as ref_5
                left join jennifer_0 as ref_6
                on (EXISTS (
                    select  
                        ref_7.student_id as c0, 
                        ref_7.student_id as c1, 
                        ref_7.student_id as c2, 
                        ref_5.student_id as c3, 
                        ref_5.student_id2 as c4, 
                        ref_5.student_id as c5, 
                        18 as c6, 
                        ref_6.c13 as c7, 
                        ref_6.c4 as c8, 
                        50 as c9, 
                        ref_6.c5 as c10, 
                        ref_7.student_id2 as c11, 
                        ref_6.c10 as c12, 
                        ref_5.student_id2 as c13, 
                        ref_7.student_id2 as c14, 
                        ref_5.student_id2 as c15, 
                        ref_6.c10 as c16, 
                        ref_7.student_id2 as c17, 
                        ref_6.c4 as c18, 
                        ref_7.student_id as c19, 
                        ref_7.student_id2 as c20, 
                        ref_6.c14 as c21, 
                        ref_6.c10 as c22, 
                        ref_5.student_id2 as c23, 
                        ref_7.student_id2 as c24, 
                        ref_6.c1 as c25, 
                        ref_5.student_id2 as c26, 
                        ref_6.c0 as c27, 
                        ref_7.student_id as c28, 
                        ref_7.student_id as c29, 
                        ref_7.student_id2 as c30, 
                        ref_6.c0 as c31
                      from 
                        students as ref_7
                      where (1=1)))
              on ((ref_6.c0 is not NULL) 
                  or (ref_5.student_id <
-- 243444543
 ref_5.student_id))
            left join students as ref_8
              right join jennifer_0 as ref_9
              on (ref_8.student_id ==
-- 2014126950
 ref_9.c0)
            on (ref_4.student_id <>
-- 159897004
 ref_6.c0)
        where (1<>1)) as subq_3
  where ((1=1)) 
    and (((1<>1)) 
      or (subq_3.c3 is NULL))
