WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when ((ref_2.student_id2 LIKE
-- 2044897763
 ref_2.student_id2) 
                or (ref_2.student_id2 LIKE
-- 2044897763
 ref_0.student_id2)) 
              or (EXISTS (
                select  
                    ref_2.student_id as c0
                  from 
                    students as ref_4
                  where (ref_1.student_id2 is not NULL) 
                    or (ref_2.student_id2 LIKE
-- 1102520059
 ref_3.student_id))) then ref_1.student_id else ref_1.student_id end
             as c0
        from 
          students as ref_0
            inner join students as ref_1
                inner join students as ref_2
                on ((ref_2.student_id <>
-- 719885386
 ref_1.student_id) 
                    and (ref_1.student_id =
-- 1649760492
 ref_2.student_id))
              left join students as ref_3
              on (ref_1.student_id !=
-- 1804289383
 cast(null as DOUBLE))
            on (ref_0.student_id = ref_2.student_id )
        where (EXISTS (
            select  
                ref_0.student_id2 as c0, 
                ref_5.student_id as c1, 
                ref_5.student_id2 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id as c4, 
                ref_3.student_id2 as c5, 
                ref_3.student_id2 as c6, 
                ref_3.student_id as c7
              from 
                students as ref_5
              where ref_2.student_id !=
-- 1804289383
 ref_3.student_id)) 
          or (EXISTS (
            select  
                ref_3.student_id as c0, 
                (select student_id2 from students)
                   as c1, 
                ref_1.student_id as c2
              from 
                students as ref_6
                  inner join students as ref_7
                  on (ref_3.student_id !=
-- 1804289383
 ref_1.student_id)
              where (select student_id from students)
                   <=
-- 424238335
 ref_2.student_id))) as subq_0
  where ((((subq_0.c0 >
-- 1189641421
 subq_0.c0) 
          or ((subq_0.c0 >=
-- 1025202362
 subq_0.c0) 
            and ((select student_id2 from students)
                 LIKE
-- 1102520059
 subq_0.c0))) 
        and (subq_0.c0 is not NULL)) 
      and (subq_0.c0 is not NULL)) 
    and ((subq_0.c0 >=
-- 1025202362
 subq_0.c0) 
      and (subq_0.c0 LIKE
-- 783368690
 cast(null as TEXT))))
select  
    subq_2.c1 as c0, 
    subq_2.c1 as c1
  from 
    (select  
            (select student_id2 from students)
               as c0, 
            ref_8.c1 as c1
          from 
            jennifer_0 as ref_8
          where ref_8.c1 LIKE
-- 1350490027
 ref_8.c1) as subq_1
      right join (select  
            ref_9.c0 as c0, 
            ref_9.c1 as c1, 
            ref_9.c0 as c2, 
            ref_9.c0 as c3, 
            ref_9.c0 as c4
          from 
            jennifer_0 as ref_9
          where ref_9.c0 is NULL) as subq_2
      on (cast(null as DOUBLE) <
-- 1957747793
 subq_2.c0)
  where (1<>1)
