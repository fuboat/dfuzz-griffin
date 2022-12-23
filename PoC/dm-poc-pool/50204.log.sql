select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  ISNUMERIC
-- 1533803669
(
    cast(cast(null as TEXT) as TEXT)) as c2, 
  subq_0.c2 as c3, 
  subq_0.c3 as c4, 
  41 as c5, 
  subq_0.c3 as c6, 
  subq_0.c2 as c7, 
  subq_0.c1 as c8, 
  subq_0.c1 as c9, 
  subq_0.c2 as c10, 
  subq_0.c3 as c11, 
  cast(nullif(subq_0.c2,
    subq_0.c1) as DOUBLE) as c12, 
  cast(coalesce(subq_0.c1,
    (select student_id from students)
      ) as DOUBLE) as c13, 
  cast(coalesce(subq_0.c1,
    subq_0.c2) as DOUBLE) as c14, 
  subq_0.c3 as c15
from 
  (select  
        28 as c0, 
        cast(nullif(ref_2.student_id,
          ref_1.student_id) as DOUBLE) as c1, 
        case when EXISTS (
            select  
                ref_0.student_id as c0, 
                ref_3.student_id as c1, 
                ref_5.student_id2 as c2, 
                ref_2.student_id2 as c3, 
                ref_2.student_id as c4
              from 
                students as ref_5
              where ((ref_1.student_id <>
-- 1460674641
 ref_2.student_id) 
                  and (ref_5.student_id !=
-- 159037710
 ref_3.student_id)) 
                or (((1=1)) 
                  or (((cast(null as DOUBLE) >
-- 270617569
 ref_5.student_id) 
                      and ((1<>1))) 
                    and (ref_4.student_id >=
-- 861746410
 ref_1.student_id)))) then ref_1.student_id else ref_1.student_id end
           as c2, 
        ref_2.student_id2 as c3
      from 
        students as ref_0
              inner join students as ref_1
              on (ref_0.student_id = ref_1.student_id )
            right join students as ref_2
              inner join students as ref_3
              on ((1=1))
            on ((1<>1))
          left join students as ref_4
          on (ref_1.student_id = ref_4.student_id )
      where ref_2.student_id >
-- 270617569
 ref_3.student_id) as subq_0
where (((subq_0.c1 >
-- 270617569
 subq_0.c2) 
      or ((subq_0.c2 >=
-- 861746410
 cast(null as DOUBLE)) 
        or (subq_0.c2 <
-- 339335164
 subq_0.c1))) 
    or (EXISTS (
      select  
          subq_0.c2 as c0, 
          REGEXP_LIKE
-- 1102713256
(
            cast(ref_6.student_id2 as TEXT),
            cast(ref_7.student_id2 as TEXT)) as c1, 
          ref_9.student_id2 as c2, 
          ref_9.student_id2 as c3, 
          ref_9.student_id2 as c4, 
          ref_9.student_id as c5, 
          ref_9.student_id2 as c6, 
          ref_7.student_id2 as c7, 
          subq_0.c1 as c8, 
          ref_6.student_id2 as c9, 
          ref_7.student_id as c10, 
          ref_6.student_id2 as c11, 
          subq_0.c3 as c12, 
          ref_6.student_id as c13, 
          98 as c14
        from 
          students as ref_6
              inner join students as ref_7
              on (EXISTS (
                  select  
                      ref_7.student_id as c0
                    from 
                      students as ref_8
                    where (1<>1)))
            inner join students as ref_9
            on ((select student_id from students)
                   >
-- 270617569
 ref_6.student_id)
        where ((subq_0.c1 LIKE
-- 1805816260
 ref_9.student_id) 
            or (EXISTS (
              select  
                  subq_0.c1 as c0, 
                  subq_0.c1 as c1, 
                  ref_10.student_id as c2, 
                  (select student_id2 from students)
                     as c3, 
                  subq_0.c1 as c4, 
                  ref_6.student_id2 as c5
                from 
                  students as ref_10
                where ref_7.student_id >
-- 270617569
 (select student_id from students)
                    ))) 
          or (((((select student_id from students)
                     >=
-- 861746410
 (select student_id from students)
                    ) 
                or ((ref_7.student_id2 LIKE
-- 481387902
 ref_9.student_id) 
                  or (subq_0.c2 ==
-- 2063762111
 ref_7.student_id))) 
              and (subq_0.c2 =
-- 1607967721
 ref_9.student_id)) 
            and ((subq_0.c3 LIKE
-- 2124149955
 ref_6.student_id2) 
              and (ref_6.student_id2 LIKE
-- 2124149955
 ref_6.student_id2)))))) 
  and (subq_0.c1 is NULL)