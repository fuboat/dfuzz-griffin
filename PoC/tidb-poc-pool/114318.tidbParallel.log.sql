WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    (select ttt from students3)
       as c1
  from 
    (select  
          ref_2.student_id2 as c0
        from 
          students3 as ref_0
              left join students3 as ref_1
              on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
            left join students as ref_2
            on (ref_2.student_id is NULL)
        where ref_2.student_id3 <=
-- 552473416
 ref_0.ttt) as subq_0
  where (ltrim
-- 748139265
(
        (select ttt from students3)
          ) ||
-- 1747844822
 VALUES
-- 588965557
(
        subq_0.c0)) 
    or (CHARACTER_LENGTH
-- 1367209095
(
        LEFT
-- 1219015469
(
          null,
          null)) |
-- 937558955
 subq_0.c0))
select  
    (select student_id4 from students3)
       as c0, 
    subq_1.c0 as c1, 
    subq_1.c6 as c2, 
    subq_1.c8 as c3, 
    subq_1.c1 as c4, 
    subq_1.c0 as c5, 
    subq_1.c2 as c6, 
    subq_1.c6 as c7, 
    subq_1.c7 as c8, 
    subq_1.c5 as c9, 
    subq_1.c6 as c10, 
    subq_1.c7 as c11, 
    subq_1.c5 as c12, 
    COERCIBILITY
-- 129834447
(
      null) as c13, 
    coalesce(subq_1.c8,
      subq_1.c7) as c14, 
    subq_1.c3 as c15, 
    subq_1.c0 as c16, 
    subq_1.c6 as c17, 
    (select ttt from students3)
       as c18, 
    subq_1.c7 as c19, 
    subq_1.c4 as c20, 
    subq_1.c3 as c21, 
    subq_1.c8 as c22, 
    subq_1.c7 as c23, 
    (select ttt from students3)
       as c24
  from 
    (select  
          ref_3.student_id as c0, 
          ref_4.c0 as c1, 
          ref_4.c0 as c2, 
          ref_4.c0 as c3, 
          (select ttt from students3)
             as c4, 
          ref_3.student_id as c5, 
          ref_3.student_id2 as c6, 
          ref_4.c0 as c7, 
          ref_3.student_id3 as c8
        from 
          students as ref_3
            inner join jennifer_0 as ref_4
            on (null !=
-- 336465782
 ref_4.c1)
        where ref_4.c1 /
-- 653468858
 null) as subq_1
  where (select ttt from students3)
       MOD
-- 1175526309
 subq_1.c0
