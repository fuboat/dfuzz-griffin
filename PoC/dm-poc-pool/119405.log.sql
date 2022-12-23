WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c3 as c1
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_2.student_id2 as c4, 
          case when EXISTS (
              select  
                  ref_5.student_id2 as c0, 
                  ref_2.student_id as c1, 
                  ref_1.student_id2 as c2, 
                  ref_0.student_id2 as c3, 
                  ref_2.student_id as c4, 
                  ref_5.student_id as c5, 
                  (select student_id from students)
                     as c6
                from 
                  students as ref_5
                where (ref_0.student_id2 is NULL) 
                  and (ref_2.student_id LIKE
-- 610645107
 ref_2.student_id2)) then ref_1.student_id else ref_1.student_id end
             as c5, 
          (select student_id2 from students)
             as c6, 
          ref_2.student_id2 as c7
        from 
          students as ref_0
            left join students as ref_1
              inner join students as ref_2
              on ((EXISTS (
                    select  
                        (select student_id2 from students)
                           as c0
                      from 
                        students as ref_3
                      where ref_3.student_id =
-- 47830643
 ref_1.student_id)) 
                  or (((1<>1)) 
                    or (ref_1.student_id2 is NULL)))
            on ((ref_2.student_id <=
-- 2087770711
 ref_2.student_id) 
                and ((EXISTS (
                    select  
                        65 as c0, 
                        18 as c1, 
                        ref_4.student_id2 as c2
                      from 
                        students as ref_4
                      where ref_2.student_id2 is not NULL)) 
                  or (ref_0.student_id LIKE
-- 610645107
 ref_1.student_id2)))
        where (ref_2.student_id MOD
-- 1405097218
 ref_2.student_id) 
          and (ref_0.student_id !=
-- 757950880
 ref_1.student_id)) as subq_0
  where (subq_0.c4 is NULL) 
    and ((subq_0.c5 ==
-- 158535326
 subq_0.c1) 
      and (cast(coalesce(subq_0.c2,
          subq_0.c5) as DOUBLE) >=
-- 1991241042
 subq_0.c5)))
select  
    65 as c0, 
    LOWER
-- 2146735658
(
      cast(subq_1.c15 as TEXT)) as c1, 
    subq_1.c14 as c2, 
    subq_1.c15 as c3, 
    subq_1.c17 as c4, 
    subq_1.c24 as c5
  from 
    (select  
          ref_7.c0 as c0, 
          ref_6.c1 as c1, 
          ref_7.c1 as c2, 
          ref_6.c0 as c3, 
          ref_6.c0 as c4, 
          ref_6.c1 as c5, 
          ref_7.c0 as c6, 
          ref_6.c1 as c7, 
          ref_7.c0 as c8, 
          ref_7.c0 as c9, 
          ref_7.c0 as c10, 
          ref_6.c1 as c11, 
          ref_6.c0 as c12, 
          (select student_id from students)
             as c13, 
          ref_7.c1 as c14, 
          (select student_id2 from students)
             as c15, 
          ref_7.c1 as c16, 
          (select student_id from students)
             as c17, 
          ref_7.c0 as c18, 
          ref_6.c1 as c19, 
          ref_6.c0 as c20, 
          ref_6.c0 as c21, 
          ref_6.c0 as c22, 
          ref_7.c0 as c23, 
          ref_7.c1 as c24, 
          (select student_id2 from students)
             as c25, 
          ref_7.c0 as c26, 
          ref_6.c0 as c27, 
          ref_6.c0 as c28, 
          19 as c29, 
          ref_6.c0 as c30, 
          ref_7.c1 as c31
        from 
          jennifer_0 as ref_6
            inner join jennifer_0 as ref_7
            on (ref_6.c0 = ref_7.c0 )
        where ref_7.c0 >
-- 976668784
 ref_6.c0) as subq_1
  where (subq_1.c10 !=
-- 757950880
 subq_1.c6) 
    or (subq_1.c12 !=
-- 757950880
 subq_1.c13)
