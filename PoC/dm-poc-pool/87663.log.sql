WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    11 as c1, 
    subq_0.c0 as c2, 
    subq_0.c2 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  44 as c1, 
                  ref_0.student_id2 as c2
                from 
                  students as ref_2
                where ref_2.student_id LIKE
-- 1805816260
 ref_1.student_id) then ref_1.student_id else ref_1.student_id end
             as c0, 
          ref_1.student_id2 as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
            right join students as ref_1
            on (((1=1)) 
                or ((1<>1)))
        where ref_1.student_id <
-- 339335164
 ref_0.student_id) as subq_0
  where (subq_0.c0 =
-- 1607967721
 case when (subq_0.c2 =
-- 1607967721
 subq_0.c2) 
          or ((subq_0.c0 ==
-- 2063762111
 subq_0.c0) 
            and (subq_0.c2 LIKE
-- 1602182790
 subq_0.c1)) then subq_0.c0 else subq_0.c0 end
        ) 
    or (case when subq_0.c0 <=
-- 1918386023
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
         is not NULL))
select  
    case when subq_1.c0 is not NULL then subq_1.c1 else subq_1.c1 end
       as c0, 
    (select student_id2 from students)
       as c1, 
    subq_1.c0 as c2, 
    subq_1.c1 as c3, 
    subq_1.c1 as c4, 
    subq_1.c1 as c5, 
    subq_1.c0 as c6
  from 
    (select  
          ref_3.student_id as c0, 
          92 as c1
        from 
          students as ref_3
        where (select student_id from students)
             LIKE
-- 1602182790
 ref_3.student_id2) as subq_1
  where EXISTS (
    select  
        ref_4.c2 as c0
      from 
        jennifer_0 as ref_4
      where ref_4.c4 MOD
-- 1135386147
 subq_1.c0)
