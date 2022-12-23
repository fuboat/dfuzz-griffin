WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    (select student_id2 from students)
       as c1
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_0.student_id2 as c1, 
                    ref_1.student_id2 as c2
                  from 
                    students as ref_1
                  where ((ref_1.student_id LIKE
-- 516600515
 ref_1.student_id) 
                      and (ref_1.student_id <=
-- 495051820
 ref_1.student_id)) 
                    or (ref_0.student_id is not NULL))) 
              and ((1=1)) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id LIKE
-- 516600515
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        ref_2.student_id as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        60 as c3, 
        ref_2.student_id as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        ref_2.student_id2 as c7, 
        ref_2.student_id2 as c8, 
        subq_0.c0 as c9, 
        case when ref_2.student_id =
-- 1268535379
 ref_2.student_id then 67 else 67 end
           as c10, 
        ref_2.student_id as c11, 
        subq_0.c0 as c12, 
        ref_2.student_id2 as c13
      from 
        students as ref_2
      where (1=1))), 

jennifer_1 AS (select  
    subq_1.c3 as c0
  from 
    (select  
          ref_3.student_id as c0, 
          ref_4.student_id as c1, 
          (select student_id from students)
             as c2, 
          30 as c3, 
          38 as c4, 
          ref_3.student_id as c5, 
          ref_3.student_id as c6
        from 
          students as ref_3
            right join students as ref_4
              inner join students as ref_5
              on (ref_4.student_id <>
-- 438328392
 ref_5.student_id)
            on ((1<>1))
        where ref_4.student_id <
-- 1760772073
 ref_4.student_id) as subq_1
  where subq_1.c2 LIKE
-- 516600515
 cast(null as DOUBLE))
select  
    ref_9.student_id2 as c0
  from 
    (select  
            ref_6.c1 as c0, 
            96 as c1, 
            ref_7.c0 as c2, 
            ref_6.c1 as c3, 
            ref_6.c1 as c4, 
            ref_6.c0 as c5, 
            ref_7.c0 as c6, 
            ref_7.c0 as c7, 
            ref_7.c0 as c8, 
            ref_7.c0 as c9, 
            ref_7.c0 as c10, 
            ref_6.c0 as c11, 
            ref_7.c0 as c12, 
            ref_6.c0 as c13, 
            ref_6.c1 as c14, 
            ref_6.c1 as c15, 
            ref_7.c0 as c16, 
            ref_7.c0 as c17
          from 
            jennifer_0 as ref_6
              right join jennifer_1 as ref_7
              on (ref_6.c0 MOD
-- 1913233071
 ref_6.c0)
          where (EXISTS (
              select  
                  (select student_id2 from students)
                     as c0, 
                  ref_6.c1 as c1, 
                  ref_6.c1 as c2, 
                  ref_6.c1 as c3, 
                  (select student_id from students)
                     as c4, 
                  ref_6.c1 as c5, 
                  ref_8.c1 as c6, 
                  ref_6.c1 as c7, 
                  ref_6.c0 as c8, 
                  (select student_id2 from students)
                     as c9, 
                  ref_8.c0 as c10, 
                  ref_6.c0 as c11
                from 
                  jennifer_0 as ref_8
                where ref_6.c1 LIKE
-- 1049077909
 ref_6.c1)) 
            or ((1=1))) as subq_2
      right join students as ref_9
        inner join (select  
              ref_10.student_id2 as c0, 
              ref_10.student_id as c1, 
              ref_10.student_id2 as c2
            from 
              students as ref_10
            where (ref_10.student_id MOD
-- 1913233071
 ref_10.student_id) 
              and (ref_10.student_id >
-- 407071331
 ref_10.student_id)) as subq_3
        on (EXISTS (
            select  
                (select student_id from students)
                   as c0
              from 
                students as ref_11
              where ref_11.student_id !=
-- 1841048024
 subq_3.c1))
      on ((((((ref_9.student_id >=
-- 1360240061
 subq_2.c13) 
                  or ((subq_2.c11 >=
-- 1360240061
 subq_2.c13) 
                    and (ref_9.student_id2 LIKE
-- 1437781094
 subq_3.c1))) 
                or (subq_2.c5 MOD
-- 1913233071
 ref_9.student_id)) 
              or ((subq_2.c15 LIKE
-- 1049077909
 subq_2.c0) 
                or (subq_2.c13 <=
-- 495051820
 subq_2.c11))) 
            or ((select student_id from students)
                 !=
-- 1841048024
 subq_2.c13)) 
          or ((1<>1)))
  where ((EXISTS (
        select  
            subq_2.c15 as c0, 
            subq_2.c8 as c1, 
            (select student_id from students)
               as c2, 
            subq_3.c1 as c3, 
            (select student_id2 from students)
               as c4
          from 
            students as ref_12
          where (1<>1))) 
      and (subq_2.c13 !=
-- 1841048024
 subq_3.c1)) 
    or (subq_2.c13 <=
-- 495051820
 subq_2.c5)
