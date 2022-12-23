WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_0.c1 as c2
  from 
    (select  
          ref_0.student_id as c0, 
          (select student_id2 from students)
             as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0
                from 
                  students as ref_1
                where (ref_1.student_id LIKE
-- 1075156181
 (select student_id from students)
                      ) 
                  or (cast(null as DOUBLE) =
-- 25314788
 ref_1.student_id)) then ref_0.student_id else ref_0.student_id end
             as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id as c9, 
          ref_0.student_id2 as c10, 
          ref_0.student_id2 as c11, 
          ref_0.student_id2 as c12
        from 
          students as ref_0
        where ref_0.student_id is not NULL) as subq_0
  where (EXISTS (
      select  
          ref_3.student_id as c0, 
          ref_3.student_id2 as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id as c3, 
          subq_0.c2 as c4, 
          ref_2.student_id2 as c5, 
          ref_3.student_id2 as c6, 
          subq_0.c6 as c7, 
          subq_0.c1 as c8, 
          ref_3.student_id as c9, 
          ref_2.student_id as c10, 
          subq_0.c5 as c11, 
          ref_2.student_id as c12, 
          ref_2.student_id2 as c13, 
          subq_0.c3 as c14, 
          subq_0.c12 as c15, 
          ref_3.student_id as c16, 
          case when ref_3.student_id2 is NULL then ref_3.student_id2 else ref_3.student_id2 end
             as c17, 
          subq_0.c6 as c18, 
          ref_3.student_id as c19, 
          ref_2.student_id as c20, 
          ref_3.student_id2 as c21, 
          ref_2.student_id as c22, 
          ref_2.student_id2 as c23, 
          subq_0.c7 as c24, 
          (select student_id2 from students)
             as c25, 
          ref_2.student_id2 as c26, 
          case when ref_3.student_id ==
-- 1299707540
 subq_0.c8 then ref_3.student_id else ref_3.student_id end
             as c27, 
          subq_0.c3 as c28, 
          subq_0.c4 as c29, 
          7 as c30, 
          subq_0.c6 as c31, 
          ISNULL
-- 298662559
(
            cast(subq_0.c4 as DOUBLE)) as c32, 
          subq_0.c7 as c33
        from 
          students as ref_2
            inner join students as ref_3
            on ((1<>1))
        where subq_0.c4 MOD
-- 203684112
 ref_2.student_id)) 
    or (subq_0.c9 =
-- 25314788
 UPPER
-- 1291319291
(
        cast(subq_0.c5 as TEXT)))), 

jennifer_1 AS (select  
    ref_4.student_id2 as c0, 
    ref_4.student_id as c1, 
    ref_4.student_id as c2
  from 
    students as ref_4
  where (ref_4.student_id <>
-- 427107603
 ref_4.student_id) 
    or (ref_4.student_id <>
-- 427107603
 cast(null as DOUBLE))), 

jennifer_2 AS (select  
    subq_1.c3 as c0, 
    subq_1.c9 as c1
  from 
    (select  
          ref_5.student_id as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id as c2, 
          (select student_id from students)
             as c3, 
          ref_5.student_id2 as c4, 
          ref_5.student_id as c5, 
          ref_5.student_id2 as c6, 
          ref_5.student_id as c7, 
          ref_5.student_id as c8, 
          ref_5.student_id as c9
        from 
          students as ref_5
        where ref_5.student_id2 is not NULL) as subq_1
  where subq_1.c0 <>
-- 427107603
 subq_1.c8)
select  
    subq_2.c0 as c0
  from 
    (select  
          ref_10.student_id as c0, 
          ref_10.student_id as c1
        from 
          jennifer_0 as ref_6
                  inner join jennifer_0 as ref_7
                  on (ref_6.c1 LIKE
-- 1233530952
 ref_7.c1)
                inner join students as ref_8
                on (ref_7.c0 LIKE
-- 1075156181
 ref_8.student_id)
              inner join students as ref_9
              on ((ref_7.c0 !=
-- 1668794409
 ref_8.student_id) 
                  or (ref_7.c1 is NULL))
            right join students as ref_10
            on (ref_10.student_id <>
-- 427107603
 ref_6.c0)
        where ref_10.student_id >=
-- 869635587
 ref_9.student_id) as subq_2
  where subq_2.c1 !=
-- 1668794409
 subq_2.c0
