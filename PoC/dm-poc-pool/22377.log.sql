WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id2 as c2, 
                  ref_0.student_id2 as c3, 
                  ref_0.student_id as c4, 
                  ref_1.student_id as c5, 
                  ref_0.student_id2 as c6, 
                  ref_1.student_id as c7, 
                  ref_0.student_id2 as c8
                from 
                  students as ref_1
                where ((1<>1)) 
                  or ((ref_1.student_id LIKE
-- 1805816260
 ref_1.student_id) 
                    or (ref_1.student_id >
-- 270617569
 ref_1.student_id))) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id >
-- 270617569
 ref_0.student_id) as subq_0
  where subq_0.c0 <
-- 339335164
 case when case when subq_0.c0 LIKE
-- 1805816260
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
           MOD
-- 1135386147
 cast(null as DOUBLE) then subq_0.c0 else subq_0.c0 end
      ), 

jennifer_1 AS (select  
    subq_2.c1 as c0, 
    subq_2.c2 as c1, 
    subq_2.c1 as c2
  from 
    (select  
          subq_1.c1 as c0, 
          subq_1.c0 as c1, 
          subq_1.c1 as c2
        from 
          (select  
                ref_2.student_id as c0, 
                ref_2.student_id as c1, 
                (select student_id2 from students)
                   as c2, 
                ref_2.student_id2 as c3, 
                ref_2.student_id2 as c4, 
                ref_2.student_id2 as c5, 
                ref_2.student_id2 as c6
              from 
                students as ref_2
              where ref_2.student_id2 is NULL) as subq_1
        where (EXISTS (
            select  
                subq_1.c0 as c0
              from 
                students as ref_3
              where (select student_id from students)
                   !=
-- 159037710
 subq_1.c0)) 
          or (subq_1.c0 ==
-- 2063762111
 (select student_id from students)
              )) as subq_2
  where 14 is NULL)
select  
    case when (1<>1) then ref_4.student_id2 else ref_4.student_id2 end
       as c0, 
    95 as c1, 
    ref_5.c0 as c2, 
    ref_4.student_id2 as c3, 
    subq_3.c1 as c4, 
    subq_3.c3 as c5, 
    (select student_id2 from students)
       as c6, 
    ref_4.student_id2 as c7
  from 
    students as ref_4
      right join jennifer_0 as ref_5
        right join (select  
              ref_6.c0 as c0, 
              ref_6.c0 as c1, 
              ref_6.c0 as c2, 
              ref_6.c0 as c3, 
              (select student_id from students)
                 as c4, 
              ref_6.c0 as c5, 
              ref_6.c0 as c6, 
              ref_6.c0 as c7, 
              ref_6.c0 as c8, 
              (select student_id2 from students)
                 as c9
            from 
              jennifer_0 as ref_6
            where (select student_id from students)
                 MOD
-- 1135386147
 ref_6.c0) as subq_3
        on ((subq_3.c2 LIKE
-- 1805816260
 subq_3.c4) 
            and (cast(null as DOUBLE) >
-- 270617569
 ref_5.c0))
      on (ref_4.student_id2 LIKE
-- 2124149955
 case when ((subq_3.c2 is not NULL) 
                and ((1=1))) 
              or (EXISTS (
                select  
                    ref_7.c0 as c0, 
                    ref_7.c0 as c1, 
                    ref_4.student_id2 as c2, 
                    ref_7.c0 as c3, 
                    ref_5.c0 as c4, 
                    (select student_id from students)
                       as c5, 
                    ref_7.c0 as c6
                  from 
                    jennifer_0 as ref_7
                  where subq_3.c2 is NULL)) then ref_4.student_id2 else ref_4.student_id2 end
            )
  where (1=1)
