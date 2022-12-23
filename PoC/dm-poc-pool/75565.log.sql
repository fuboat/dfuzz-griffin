WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id2 as c1
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 753151054
 ref_1.student_id2) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id <
-- 1879285455
 ref_0.student_id) as subq_0
  where ((subq_0.c0 is NULL) 
      and ((((subq_0.c0 is NULL) 
            and ((1=1))) 
          and (cast(null as TEXT) LIKE
-- 1485482816
 (select student_id2 from students)
              )) 
        and ((cast(null as TEXT) LIKE
-- 1485482816
 cast(null as TEXT)) 
          or (subq_0.c0 ==
-- 1666878638
 subq_0.c0)))) 
    or ((1<>1)))
select  
    ref_4.c0 as c0, 
    20 as c1, 
    subq_1.c0 as c2, 
    subq_1.c5 as c3, 
    ref_5.student_id2 as c4, 
    case when ((cast(null as DOUBLE) >
-- 80147293
 subq_1.c7) 
          or (subq_1.c7 LIKE
-- 886256344
 ref_5.student_id)) 
        or (ref_5.student_id <
-- 1879285455
 ref_4.c0) then ref_4.c0 else ref_4.c0 end
       as c5, 
    ref_4.c0 as c6, 
    cast(nullif(ref_5.student_id,
      UCASE
-- 78900713
(
        cast(ref_5.student_id2 as TEXT))) as DOUBLE) as c7, 
    ref_5.student_id2 as c8, 
    subq_1.c5 as c9, 
    17 as c10, 
    subq_1.c5 as c11
  from 
    (select  
              ref_2.c0 as c0, 
              ref_2.c0 as c1, 
              ref_2.c0 as c2, 
              43 as c3, 
              ref_2.c0 as c4, 
              ref_3.student_id2 as c5, 
              ref_2.c0 as c6, 
              ref_2.c0 as c7
            from 
              jennifer_0 as ref_2
                right join students as ref_3
                on (ref_2.c0 = ref_3.student_id )
            where ref_3.student_id2 LIKE
-- 1485482816
 (select student_id2 from students)
                ) as subq_1
        right join jennifer_0 as ref_4
        on (cast(null as TEXT) LIKE
-- 748034084
 subq_1.c7)
      right join students as ref_5
      on (((subq_1.c5 is not NULL) 
            or (subq_1.c6 <=
-- 939998119
 subq_1.c2)) 
          and (EXISTS (
            select  
                ref_4.c0 as c0, 
                subq_1.c7 as c1, 
                ref_6.student_id as c2
              from 
                students as ref_6
              where ref_5.student_id is not NULL)))
  where (subq_1.c6 LIKE
-- 886256344
 subq_1.c1) 
    or (subq_1.c4 is NULL)
