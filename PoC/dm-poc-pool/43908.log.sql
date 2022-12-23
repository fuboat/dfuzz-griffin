WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1, 
    subq_0.c1 as c2, 
    subq_0.c1 as c3
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1
        from 
          students as ref_0
        where ref_0.student_id >
-- 228698447
 ref_0.student_id) as subq_0
  where subq_0.c0 <
-- 243444543
 subq_0.c0), 

jennifer_1 AS (select  
    cast(nullif(ref_1.student_id,
      ref_1.student_id) as DOUBLE) as c0, 
    ref_1.student_id as c1, 
    ref_1.student_id as c2
  from 
    students as ref_1
  where ref_1.student_id2 LIKE
-- 1769615304
 ref_1.student_id2), 

jennifer_2 AS (select  
    subq_1.c6 as c0, 
    subq_1.c5 as c1, 
    subq_1.c6 as c2, 
    subq_1.c6 as c3, 
    subq_1.c5 as c4, 
    subq_1.c2 as c5, 
    subq_1.c3 as c6, 
    subq_1.c3 as c7, 
    subq_1.c0 as c8, 
    subq_1.c4 as c9, 
    subq_1.c0 as c10, 
    subq_1.c1 as c11, 
    subq_1.c5 as c12
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id2 as c3, 
          case when EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  ref_2.student_id2 as c1, 
                  ref_2.student_id as c2, 
                  ref_2.student_id as c3, 
                  ref_3.student_id as c4, 
                  ref_3.student_id as c5, 
                  ref_3.student_id as c6, 
                  ref_3.student_id as c7, 
                  ref_3.student_id as c8, 
                  ref_3.student_id as c9, 
                  ref_3.student_id as c10, 
                  ref_2.student_id as c11, 
                  ref_3.student_id2 as c12, 
                  ref_2.student_id as c13, 
                  (select student_id2 from students)
                     as c14, 
                  ref_2.student_id2 as c15
                from 
                  students as ref_3
                where ref_3.student_id LIKE
-- 1375552878
 ref_3.student_id) then ref_2.student_id else ref_2.student_id end
             as c4, 
          case when ref_2.student_id is NULL then ref_2.student_id2 else ref_2.student_id2 end
             as c5, 
          ref_2.student_id2 as c6
        from 
          students as ref_2
        where (select student_id from students)
             is NULL) as subq_1
  where (cast(coalesce(subq_1.c4,
        subq_1.c4) as DOUBLE) LIKE
-- 1375552878
 subq_1.c1) 
    and (EXISTS (
      select  
          subq_1.c6 as c0
        from 
          students as ref_4
        where (ref_4.student_id is NULL) 
          and ((subq_1.c4 >=
-- 879683501
 subq_1.c4) 
            or (subq_1.c2 <>
-- 159897004
 subq_1.c2)))))
select  
    subq_2.c1 as c0, 
    subq_2.c0 as c1
  from 
    (select  
          ref_7.student_id as c0, 
          ref_6.student_id2 as c1, 
          ref_7.student_id as c2
        from 
          jennifer_2 as ref_5
            inner join students as ref_6
                inner join students as ref_7
                on (((select student_id from students)
                         <>
-- 159897004
 ref_6.student_id) 
                    and (EXISTS (
                      select  
                          ref_8.student_id2 as c0, 
                          ref_7.student_id as c1, 
                          ref_6.student_id as c2, 
                          ref_6.student_id as c3, 
                          22 as c4
                        from 
                          students as ref_8
                        where ref_6.student_id <
-- 243444543
 ref_6.student_id)))
              right join jennifer_1 as ref_9
              on ((ref_9.c1 =
-- 188043983
 ref_9.c1) 
                  or ((EXISTS (
                      select  
                          ref_6.student_id2 as c0, 
                          ref_10.c1 as c1
                        from 
                          jennifer_2 as ref_10
                        where (1=1))) 
                    and ((1<>1))))
            on (ref_6.student_id <
-- 243444543
 ref_5.c5)
        where cast(null as DOUBLE) <=
-- 2045064825
 ref_5.c5) as subq_2
  where subq_2.c0 ==
-- 2014126950
 subq_2.c2
