WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_3.student_id as c1
                from 
                  students as ref_3
                where ref_0.student_id LIKE
-- 415522325
 ref_3.student_id) then ref_0.student_id else ref_0.student_id end
             as c0, 
          52 as c1
        from 
          students as ref_0
            right join students as ref_1
              right join students as ref_2
              on (ref_1.student_id MOD
-- 695466127
 ref_2.student_id)
            on (cast(null as DOUBLE) <=
-- 1434322197
 ref_0.student_id)
        where ref_0.student_id2 is NULL) as subq_0
  where case when subq_0.c0 <=
-- 1434322197
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       >
-- 1528806445
 subq_0.c0)
select  
    subq_1.c1 as c0, 
    subq_2.c9 as c1, 
    ref_8.student_id2 as c2, 
    subq_2.c13 as c3, 
    case when (select student_id from students)
           MOD
-- 695466127
 subq_2.c1 then subq_2.c9 else subq_2.c9 end
       as c4
  from 
    (select  
                ref_4.c0 as c0, 
                ref_4.c1 as c1, 
                ref_4.c1 as c2, 
                ref_4.c1 as c3, 
                ref_4.c1 as c4, 
                ref_4.c1 as c5, 
                ref_4.c0 as c6, 
                5 as c7
              from 
                jennifer_0 as ref_4
              where EXISTS (
                select  
                    ref_4.c1 as c0, 
                    ref_4.c0 as c1, 
                    ref_5.student_id as c2, 
                    ref_5.student_id as c3, 
                    ref_5.student_id as c4, 
                    ref_5.student_id2 as c5, 
                    ref_4.c0 as c6
                  from 
                    students as ref_5
                  where ref_5.student_id LIKE
-- 415522325
 ref_5.student_id)) as subq_1
          inner join (select  
                ref_6.c1 as c0, 
                ref_6.c1 as c1, 
                ref_6.c1 as c2, 
                ref_6.c1 as c3, 
                ref_6.c0 as c4, 
                ref_6.c1 as c5, 
                ref_6.c1 as c6, 
                ref_6.c0 as c7, 
                ref_6.c0 as c8, 
                ref_6.c0 as c9, 
                ref_6.c1 as c10, 
                ref_6.c0 as c11, 
                ref_6.c1 as c12, 
                ref_6.c1 as c13, 
                ref_6.c1 as c14, 
                ref_6.c1 as c15, 
                ref_6.c1 as c16
              from 
                jennifer_0 as ref_6
              where (1<>1)) as subq_2
          on (EXISTS (
              select  
                  ref_7.student_id2 as c0, 
                  subq_2.c7 as c1, 
                  subq_1.c3 as c2, 
                  subq_2.c16 as c3, 
                  ref_7.student_id2 as c4, 
                  subq_1.c6 as c5
                from 
                  students as ref_7
                where (1=1)))
        left join students as ref_8
        on ((select student_id2 from students)
               is not NULL)
      right join students as ref_9
      on (subq_2.c10 <
-- 1151297278
 subq_2.c3)
  where (((1=1)) 
      or (ref_9.student_id2 LIKE
-- 332238283
 case when subq_1.c4 <
-- 1151297278
 subq_1.c5 then subq_1.c4 else subq_1.c4 end
          )) 
    and (subq_2.c5 ==
-- 1916250774
 subq_2.c5)
