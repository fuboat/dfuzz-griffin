WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id as c2, 
                  ref_1.student_id as c3
                from 
                  students as ref_1
                where (ref_0.student_id LIKE
-- 410409117
 ref_0.student_id2) 
                  and (ref_1.student_id <=
-- 1900553541
 ref_0.student_id)) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id <=
-- 1900553541
 ref_0.student_id) as subq_0
  where case when ((subq_0.c0 LIKE
-- 410409117
 cast(null as TEXT)) 
          and (((subq_0.c0 >
-- 1780172261
 subq_0.c0) 
              or (subq_0.c0 is not NULL)) 
            or (subq_0.c0 <
-- 672655340
 subq_0.c0))) 
        or (subq_0.c0 MOD
-- 1866000081
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
       >=
-- 1450956042
 subq_0.c0)
select  
    ref_7.student_id as c0
  from 
    jennifer_0 as ref_2
        right join jennifer_0 as ref_3
          right join students as ref_4
          on (ref_3.c6 MOD
-- 1866000081
 ref_3.c0)
        on ((1<>1))
      left join (select  
              ref_5.c4 as c0, 
              ref_5.c3 as c1, 
              ref_5.c0 as c2, 
              ref_5.c5 as c3, 
              (select student_id from students)
                 as c4, 
              ref_5.c7 as c5, 
              ref_5.c3 as c6, 
              ref_5.c1 as c7
            from 
              jennifer_0 as ref_5
            where EXISTS (
              select  
                  ref_5.c6 as c0, 
                  ref_6.student_id as c1
                from 
                  students as ref_6
                where ref_5.c5 =
-- 337453826
 ref_5.c0)) as subq_1
        inner join students as ref_7
        on (ref_7.student_id2 LIKE
-- 1516266761
 ref_7.student_id2)
      on (ref_2.c5 <
-- 672655340
 (select student_id from students)
            )
  where ref_3.c4 >
-- 1780172261
 case when subq_1.c5 is not NULL then ref_3.c5 else ref_3.c5 end
      
