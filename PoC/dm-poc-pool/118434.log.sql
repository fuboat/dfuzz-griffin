WITH 
jennifer_0 AS (select  
    subq_0.c6 as c0, 
    subq_0.c1 as c1, 
    subq_0.c4 as c2, 
    subq_0.c3 as c3, 
    subq_0.c2 as c4, 
    subq_0.c2 as c5, 
    (select student_id from students)
       as c6, 
    48 as c7, 
    subq_0.c4 as c8
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id as c2, 
                  ref_0.student_id2 as c3
                from 
                  students as ref_1
                where (ref_1.student_id <
-- 1760772073
 ref_1.student_id) 
                  and (ref_0.student_id2 LIKE
-- 1437781094
 ref_1.student_id)) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          (select student_id from students)
             as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6
        from 
          students as ref_0
        where ref_0.student_id =
-- 1268535379
 (select student_id from students)
            ) as subq_0
  where EXISTS (
    select  
        subq_0.c5 as c0, 
        subq_0.c4 as c1, 
        subq_0.c3 as c2, 
        (select student_id from students)
           as c3, 
        ref_2.student_id as c4, 
        case when ref_2.student_id MOD
-- 1913233071
 subq_0.c4 then subq_0.c0 else subq_0.c0 end
           as c5, 
        ref_2.student_id2 as c6, 
        subq_0.c2 as c7
      from 
        students as ref_2
      where (1=1))), 

jennifer_1 AS (select  
    ref_5.student_id2 as c0, 
    ISNUMERIC
-- 1351777440
(
      cast(subq_1.c4 as TEXT)) as c1
  from 
    (select  
            ref_4.student_id2 as c0, 
            ref_4.student_id as c1, 
            ref_4.student_id as c2, 
            ref_3.student_id2 as c3, 
            ref_3.student_id2 as c4
          from 
            students as ref_3
              left join students as ref_4
              on (cast(null as DOUBLE) <>
-- 438328392
 ref_3.student_id)
          where ((ref_3.student_id2 LIKE
-- 1437781094
 ref_4.student_id) 
              or (((1=1)) 
                and (((ref_3.student_id2 LIKE
-- 1437781094
 ref_4.student_id) 
                    and ((ref_4.student_id2 is NULL) 
                      or ((1<>1)))) 
                  or ((select student_id from students)
                       LIKE
-- 516600515
 cast(null as DOUBLE))))) 
            or (ref_4.student_id ==
-- 934472577
 ref_4.student_id)) as subq_1
      left join students as ref_5
      on (subq_1.c3 LIKE
-- 1437781094
 ref_5.student_id)
  where subq_1.c1 <=
-- 495051820
 subq_1.c2)
select  
    subq_3.c4 as c0, 
    subq_3.c0 as c1, 
    subq_3.c1 as c2
  from 
    (select  
            ref_6.c1 as c0, 
            ref_6.c8 as c1, 
            ref_6.c2 as c2, 
            ref_6.c8 as c3, 
            ref_6.c6 as c4, 
            ref_6.c1 as c5, 
            ref_6.c4 as c6, 
            ref_6.c8 as c7, 
            ref_6.c2 as c8, 
            ref_6.c2 as c9, 
            ref_6.c4 as c10, 
            ref_6.c4 as c11, 
            ref_6.c1 as c12, 
            ref_6.c0 as c13, 
            ref_6.c6 as c14, 
            ref_6.c5 as c15, 
            ref_6.c6 as c16
          from 
            jennifer_0 as ref_6
          where ref_6.c6 <
-- 1760772073
 ref_6.c4) as subq_2
      inner join (select  
            ref_7.c6 as c0, 
            ref_7.c8 as c1, 
            ref_7.c6 as c2, 
            ref_7.c8 as c3, 
            ref_7.c4 as c4
          from 
            jennifer_0 as ref_7
          where (1=1)) as subq_3
      on (subq_2.c3 >=
-- 1360240061
 subq_2.c15)
  where (select student_id from students)
       ==
-- 934472577
 subq_2.c1
