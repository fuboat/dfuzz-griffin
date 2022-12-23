WITH 
jennifer_0 AS (select  
    subq_0.c22 as c0, 
    case when (subq_0.c1 >=
-- 1277250166
 subq_0.c11) 
        and (subq_0.c1 LIKE
-- 246300443
 subq_0.c21) then subq_0.c8 else subq_0.c8 end
       as c1, 
    subq_0.c2 as c2, 
    subq_0.c0 as c3, 
    subq_0.c19 as c4, 
    subq_0.c7 as c5, 
    case when (subq_0.c11 <>
-- 1865226631
 subq_0.c20) 
        and (subq_0.c25 <>
-- 1865226631
 subq_0.c22) then subq_0.c3 else subq_0.c3 end
       as c6, 
    subq_0.c25 as c7, 
    subq_0.c13 as c8, 
    subq_0.c8 as c9, 
    subq_0.c13 as c10, 
    CONCAT_WS
-- 651809886
(
      cast(subq_0.c8 as DOUBLE),
      cast(cast(coalesce((select student_id2 from students)
          ,
        subq_0.c24) as TEXT) as TEXT)) as c11, 
    case when subq_0.c11 LIKE
-- 940626983
 subq_0.c20 then subq_0.c16 else subq_0.c16 end
       as c12
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id as c9, 
          ref_0.student_id2 as c10, 
          ref_0.student_id as c11, 
          ref_0.student_id2 as c12, 
          ref_0.student_id as c13, 
          (select student_id2 from students)
             as c14, 
          ref_0.student_id2 as c15, 
          ref_0.student_id2 as c16, 
          ref_0.student_id as c17, 
          (select student_id2 from students)
             as c18, 
          ref_0.student_id2 as c19, 
          ref_0.student_id as c20, 
          ref_0.student_id2 as c21, 
          ref_0.student_id as c22, 
          ref_0.student_id2 as c23, 
          ref_0.student_id2 as c24, 
          ref_0.student_id as c25, 
          (select student_id2 from students)
             as c26, 
          ref_0.student_id2 as c27, 
          ref_0.student_id as c28
        from 
          students as ref_0
        where (ref_0.student_id2 is not NULL) 
          or ((ref_0.student_id !=
-- 335449044
 ref_0.student_id) 
            and (ref_0.student_id LIKE
-- 940626983
 ref_0.student_id))) as subq_0
  where subq_0.c25 !=
-- 335449044
 subq_0.c25), 

jennifer_1 AS (select  
    subq_1.c2 as c0, 
    subq_1.c0 as c1, 
    subq_1.c2 as c2
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id as c1, 
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0
                from 
                  students as ref_2
                where EXISTS (
                  select  
                      ref_1.student_id as c0
                    from 
                      students as ref_3
                    where (ref_3.student_id >
-- 115988787
 ref_3.student_id) 
                      and (((cast(null as DOUBLE) !=
-- 335449044
 ref_2.student_id) 
                          or (ref_2.student_id2 LIKE
-- 1399215291
 ref_1.student_id)) 
                        or ((1=1))))) then 82 else 82 end
             as c2
        from 
          students as ref_1
        where (ref_1.student_id >
-- 115988787
 ref_1.student_id) 
          or (ref_1.student_id <=
-- 869639889
 ref_1.student_id)) as subq_1
  where EXISTS (
    select  
        ref_4.student_id as c0, 
        ref_4.student_id as c1, 
        LCASE
-- 1360728446
(
          cast(ref_4.student_id2 as TEXT)) as c2, 
        subq_1.c2 as c3, 
        ref_4.student_id2 as c4
      from 
        students as ref_4
      where ref_4.student_id !=
-- 335449044
 cast(null as DOUBLE)))
select  
    subq_2.c3 as c0
  from 
    (select  
          ref_6.c1 as c0, 
          ref_5.student_id as c1, 
          ref_6.c2 as c2, 
          ref_5.student_id as c3
        from 
          students as ref_5
              right join jennifer_1 as ref_6
              on (ref_5.student_id LIKE
-- 246300443
 (select student_id2 from students)
                    )
            right join jennifer_1 as ref_7
            on (ref_6.c1 <>
-- 1865226631
 ref_7.c1)
        where ref_6.c1 >
-- 115988787
 ref_5.student_id) as subq_2
  where (subq_2.c3 >
-- 115988787
 subq_2.c1) 
    or ((subq_2.c1 >
-- 115988787
 subq_2.c3) 
      or (subq_2.c3 MOD
-- 1830389349
 subq_2.c0))
