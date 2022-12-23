WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    ref_0.student_id2 as c1, 
    ref_0.student_id as c2, 
    (select student_id2 from students)
       as c3, 
    ref_0.student_id as c4, 
    case when (1=1) then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c5, 
    ref_0.student_id2 as c6, 
    cast(coalesce(ref_0.student_id2,
      cast(null as TEXT)) as TEXT) as c7, 
    ref_4.student_id2 as c8, 
    subq_1.c1 as c9, 
    subq_1.c0 as c10
  from 
    students as ref_0
          inner join (select  
                ref_1.student_id2 as c0, 
                ref_1.student_id2 as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id2 as c3, 
                ref_1.student_id as c4, 
                ref_1.student_id as c5, 
                ref_1.student_id2 as c6, 
                ref_1.student_id2 as c7, 
                ref_1.student_id2 as c8, 
                ref_1.student_id2 as c9, 
                ref_1.student_id2 as c10, 
                ref_1.student_id as c11, 
                ref_1.student_id as c12, 
                ref_1.student_id as c13
              from 
                students as ref_1
              where ref_1.student_id =
-- 1607967721
 (select student_id from students)
                  ) as subq_0
          on (ref_0.student_id = subq_0.c4 )
        inner join students as ref_2
        on ((subq_0.c11 <>
-- 1460674641
 subq_0.c5) 
            and ((1<>1)))
      left join (select  
              ref_3.student_id2 as c0, 
              ref_3.student_id2 as c1
            from 
              students as ref_3
            where ref_3.student_id <>
-- 1460674641
 ref_3.student_id) as subq_1
        inner join students as ref_4
        on (subq_1.c0 is NULL)
      on ((1<>1))
  where ref_0.student_id MOD
-- 1135386147
 subq_0.c12), 

jennifer_1 AS (select  
    subq_2.c4 as c0, 
    subq_2.c1 as c1, 
    subq_2.c5 as c2, 
    subq_2.c3 as c3, 
    (select student_id2 from students)
       as c4
  from 
    (select  
          ref_5.student_id2 as c0, 
          ref_5.student_id2 as c1, 
          ref_5.student_id2 as c2, 
          ref_5.student_id2 as c3, 
          ref_5.student_id as c4, 
          ref_5.student_id as c5, 
          ref_5.student_id2 as c6, 
          ref_5.student_id as c7, 
          case when EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_5.student_id2 as c1, 
                  ref_6.student_id2 as c2, 
                  17 as c3, 
                  ref_6.student_id2 as c4, 
                  ref_5.student_id as c5, 
                  ref_5.student_id as c6
                from 
                  students as ref_6
                where (select student_id from students)
                     LIKE
-- 1602182790
 ref_6.student_id2) then ref_5.student_id2 else ref_5.student_id2 end
             as c8
        from 
          students as ref_5
        where ref_5.student_id !=
-- 159037710
 ref_5.student_id) as subq_2
  where (subq_2.c7 <>
-- 1460674641
 subq_2.c5) 
    or (EXISTS (
      select  
          ref_7.student_id2 as c0, 
          subq_2.c8 as c1, 
          ref_7.student_id as c2, 
          ref_7.student_id as c3, 
          subq_2.c8 as c4, 
          subq_2.c1 as c5, 
          (select student_id2 from students)
             as c6, 
          subq_2.c1 as c7
        from 
          students as ref_7
        where ref_7.student_id !=
-- 159037710
 case when subq_2.c4 !=
-- 159037710
 subq_2.c7 then ref_7.student_id else ref_7.student_id end
            )))
select  
    subq_4.c0 as c0, 
    subq_4.c1 as c1, 
    subq_4.c4 as c2
  from 
    (select  
            ref_8.student_id as c0
          from 
            students as ref_8
          where ref_8.student_id LIKE
-- 1805816260
 ref_8.student_id) as subq_3
      right join (select  
            ref_9.c1 as c0, 
            ref_9.c2 as c1, 
            ref_9.c2 as c2, 
            (select student_id from students)
               as c3, 
            ref_9.c3 as c4
          from 
            jennifer_1 as ref_9
          where ref_9.c0 <>
-- 1460674641
 ref_9.c2) as subq_4
      on (subq_4.c1 LIKE
-- 1805816260
 subq_4.c1)
  where (1=1)
