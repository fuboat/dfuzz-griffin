WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ref_0.student_id as c1
  from 
    students as ref_0
  where (ref_0.student_id MOD
-- 2093428923
 ref_0.student_id) 
    and (ref_0.student_id <=
-- 376291125
 ref_0.student_id)), 

jennifer_1 AS (select  
    ref_1.student_id as c0, 
    ref_1.student_id as c1
  from 
    students as ref_1
  where ref_1.student_id MOD
-- 2093428923
 ref_1.student_id), 

jennifer_2 AS (select  
    (select student_id from students)
       as c0, 
    subq_0.c2 as c1, 
    subq_0.c2 as c2, 
    subq_0.c4 as c3, 
    subq_0.c7 as c4, 
    subq_0.c4 as c5
  from 
    (select  
          ref_2.student_id2 as c0, 
          case when ref_2.student_id LIKE
-- 369618236
 ref_2.student_id2 then ref_2.student_id else ref_2.student_id end
             as c1, 
          ref_2.student_id2 as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id2 as c4, 
          case when (ref_2.student_id MOD
-- 2093428923
 cast(null as DOUBLE)) 
              or (EXISTS (
                select  
                    ref_2.student_id2 as c0, 
                    ref_2.student_id as c1, 
                    ref_3.student_id as c2, 
                    ref_2.student_id as c3
                  from 
                    students as ref_3
                  where ref_3.student_id2 LIKE
-- 1767261420
 cast(null as TEXT))) then ref_2.student_id else ref_2.student_id end
             as c5, 
          ref_2.student_id2 as c6, 
          ref_2.student_id2 as c7, 
          ref_2.student_id as c8, 
          ref_2.student_id as c9, 
          (select student_id from students)
             as c10, 
          ref_2.student_id as c11
        from 
          students as ref_2
        where ref_2.student_id >
-- 977987422
 ref_2.student_id) as subq_0
  where ((subq_0.c5 LIKE
-- 1730888980
 subq_0.c5) 
      or (subq_0.c10 <=
-- 376291125
 RTRIM
-- 734673185
(
          cast(subq_0.c9 as DOUBLE),
          cast(subq_0.c1 as DOUBLE)))) 
    or ((subq_0.c1 <
-- 2008572202
 subq_0.c5) 
      and (subq_0.c5 !=
-- 829056151
 subq_0.c5)))
select  
    subq_2.c4 as c0, 
    subq_1.c0 as c1, 
    subq_1.c3 as c2, 
    subq_1.c4 as c3, 
    subq_1.c4 as c4, 
    ref_5.c2 as c5, 
    ref_5.c1 as c6
  from 
    (select  
              ref_4.c0 as c0, 
              ref_4.c0 as c1, 
              ref_4.c0 as c2, 
              ref_4.c1 as c3, 
              ref_4.c0 as c4, 
              (select student_id from students)
                 as c5
            from 
              jennifer_0 as ref_4
            where ref_4.c1 LIKE
-- 369618236
 cast(null as TEXT)) as subq_1
        right join jennifer_2 as ref_5
        on (subq_1.c2 <>
-- 2052854602
 subq_1.c5)
      right join (select  
            ref_6.student_id2 as c0, 
            ref_6.student_id2 as c1, 
            ref_6.student_id2 as c2, 
            (select student_id2 from students)
               as c3, 
            ref_6.student_id as c4, 
            ref_6.student_id2 as c5, 
            ref_6.student_id2 as c6, 
            ref_6.student_id as c7, 
            ref_6.student_id as c8, 
            ref_6.student_id2 as c9, 
            37 as c10, 
            93 as c11
          from 
            students as ref_6
          where ref_6.student_id <
-- 2008572202
 ref_6.student_id) as subq_2
      on ((subq_2.c4 ==
-- 299872531
 subq_1.c3) 
          and (((1<>1)) 
            or ((1=1))))
  where (1=1)
