WITH 
jennifer_0 AS (select  
    subq_0.c18 as c0, 
    subq_0.c20 as c1, 
    subq_0.c21 as c2
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_1.student_id2 as c1, 
          87 as c2, 
          ref_0.student_id as c3, 
          ref_1.student_id as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id as c7, 
          ref_1.student_id2 as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id2 as c10, 
          ref_1.student_id2 as c11, 
          ref_0.student_id as c12, 
          ref_0.student_id as c13, 
          ref_0.student_id as c14, 
          67 as c15, 
          12 as c16, 
          case when (ref_1.student_id ==
-- 1149306577
 ref_0.student_id) 
              or ((EXISTS (
                  select  
                      ref_0.student_id2 as c0, 
                      (select student_id2 from students)
                         as c1, 
                      ref_2.student_id as c2, 
                      ref_1.student_id2 as c3
                    from 
                      students as ref_2
                    where ((ref_2.student_id <>
-- 1562200406
 ref_0.student_id) 
                        and (ref_0.student_id is not NULL)) 
                      or ((ref_0.student_id2 LIKE
-- 889164757
 ref_0.student_id2) 
                        or (ref_1.student_id2 LIKE
-- 1928295252
 ref_0.student_id)))) 
                or (ref_1.student_id <=
-- 552620548
 ref_0.student_id)) then ref_0.student_id2 else ref_0.student_id2 end
             as c17, 
          ref_0.student_id as c18, 
          ref_0.student_id2 as c19, 
          ref_0.student_id as c20, 
          ref_1.student_id as c21, 
          ref_0.student_id2 as c22, 
          ref_1.student_id2 as c23
        from 
          students as ref_0
            left join students as ref_1
            on (ref_0.student_id = ref_1.student_id )
        where (ref_1.student_id ==
-- 1149306577
 ref_0.student_id) 
          and (ref_1.student_id <=
-- 552620548
 ref_1.student_id)) as subq_0
  where (EXISTS (
      select  
          ref_3.student_id2 as c0, 
          subq_0.c17 as c1, 
          subq_0.c13 as c2, 
          case when (subq_0.c4 >=
-- 1783002463
 subq_0.c3) 
              and ((1=1)) then ref_3.student_id else ref_3.student_id end
             as c3, 
          subq_0.c11 as c4, 
          subq_0.c17 as c5, 
          subq_0.c2 as c6, 
          ref_3.student_id as c7, 
          ref_3.student_id as c8
        from 
          students as ref_3
        where (select student_id from students)
             MOD
-- 666200345
 subq_0.c14)) 
    and (subq_0.c20 >=
-- 1783002463
 subq_0.c3))
select  
    subq_1.c2 as c0, 
    subq_1.c6 as c1, 
    GREATEST
-- 51755766
(
      cast((select student_id2 from students)
         as TEXT),
      cast(ref_7.c1 as DOUBLE)) as c2, 
    (select student_id from students)
       as c3, 
    ref_5.student_id2 as c4, 
    subq_1.c1 as c5
  from 
    students as ref_4
            left join students as ref_5
            on (ref_4.student_id = ref_5.student_id )
          inner join jennifer_0 as ref_6
          on (ref_4.student_id = ref_6.c0 )
        left join jennifer_0 as ref_7
        on (ref_7.c2 is NULL)
      left join (select  
              ref_8.student_id2 as c0, 
              ref_8.student_id2 as c1, 
              ref_8.student_id as c2, 
              ref_8.student_id as c3, 
              ref_8.student_id as c4, 
              ref_8.student_id as c5, 
              ref_8.student_id2 as c6
            from 
              students as ref_8
            where ((ref_8.student_id2 LIKE
-- 889164757
 ref_8.student_id2) 
                or ((1=1))) 
              or (ref_8.student_id !=
-- 1699340650
 ref_8.student_id)) as subq_1
        inner join jennifer_0 as ref_9
        on (subq_1.c2 is not NULL)
      on (ref_7.c0 <=
-- 552620548
 ref_6.c0)
  where cast(nullif(cast(null as DOUBLE),
      subq_1.c2) as DOUBLE) <
-- 796529518
 ref_9.c2
