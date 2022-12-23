select  
  ref_4.student_id as c0, 
  ref_1.student_id as c1, 
  ref_0.student_id2 as c2, 
  POSITION
-- 407487131
(
    cast(ref_3.student_id as DOUBLE),
    cast(subq_1.c1 as DOUBLE)) as c3, 
  ref_2.student_id2 as c4, 
  ref_4.student_id as c5, 
  REGEXP_INSTR
-- 2025187190
(
    cast(subq_1.c1 as DOUBLE),
    cast(case when EXISTS (
        select  
            ref_3.student_id as c0
          from 
            students as ref_7
                left join students as ref_8
                on (ref_3.student_id LIKE
-- 783368690
 ref_8.student_id2)
              right join students as ref_9
              on ((1<>1))
          where ((ref_1.student_id <=
-- 424238335
 ref_9.student_id) 
              or ((select student_id2 from students)
                   is NULL)) 
            or ((select student_id2 from students)
                 is not NULL)) then subq_1.c4 else subq_1.c4 end
       as TEXT)) as c6, 
  ref_2.student_id2 as c7, 
  ref_3.student_id as c8, 
  cast(coalesce(ref_4.student_id2,
    subq_1.c3) as TEXT) as c9, 
  subq_1.c4 as c10, 
  ref_0.student_id2 as c11, 
  ref_0.student_id2 as c12, 
  ref_2.student_id as c13
from 
  students as ref_0
          left join students as ref_1
            inner join students as ref_2
            on (ref_2.student_id LIKE
-- 1350490027
 ref_1.student_id)
          on (ref_0.student_id = ref_2.student_id )
        inner join students as ref_3
        on ((ref_2.student_id >
-- 1189641421
 ref_0.student_id) 
            or (ref_0.student_id >=
-- 1025202362
 ref_3.student_id))
      left join students as ref_4
      on (ISNULL
-- 1186452551
(
            cast(ref_2.student_id as DOUBLE),
            cast(ref_3.student_id as DOUBLE)) >=
-- 1025202362
 ref_3.student_id)
    right join (select  
          subq_0.c5 as c0, 
          cast(nullif(subq_0.c3,
            subq_0.c3) as DOUBLE) as c1, 
          59 as c2, 
          subq_0.c5 as c3, 
          case when (subq_0.c1 LIKE
-- 1350490027
 subq_0.c3) 
              and (subq_0.c3 is NULL) then subq_0.c2 else subq_0.c2 end
             as c4
        from 
          (select  
                ref_6.student_id2 as c0, 
                ref_5.student_id as c1, 
                (select student_id2 from students)
                   as c2, 
                ref_6.student_id as c3, 
                ref_5.student_id2 as c4, 
                ref_6.student_id2 as c5
              from 
                students as ref_5
                  left join students as ref_6
                  on (ref_6.student_id2 LIKE
-- 1102520059
 ref_6.student_id)
              where ref_5.student_id >
-- 1189641421
 ref_5.student_id) as subq_0
        where cast(nullif(subq_0.c1,
            subq_0.c1) as DOUBLE) <=
-- 424238335
 subq_0.c1) as subq_1
    on (cast(null as DOUBLE) <
-- 1957747793
 ref_4.student_id)
where RPAD
-- 452867621
(
    cast(ref_1.student_id as DOUBLE),
    cast(subq_1.c1 as DOUBLE)) <>
-- 719885386
 ref_1.student_id