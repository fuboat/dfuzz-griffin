WITH 
jennifer_0 AS (select  
    cast(nullif(ref_0.student_id,
      ref_0.student_id) as DOUBLE) as c0
  from 
    students as ref_0
  where ref_0.student_id2 is not NULL), 

jennifer_1 AS (select  
    subq_0.c3 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    60 as c3, 
    subq_0.c2 as c4, 
    subq_0.c0 as c5, 
    subq_0.c2 as c6, 
    88 as c7, 
    case when (1<>1) then subq_0.c0 else subq_0.c0 end
       as c8, 
    subq_0.c3 as c9
  from 
    (select  
          ref_1.student_id2 as c0, 
          30 as c1, 
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  (select student_id from students)
                     as c1
                from 
                  students as ref_2
                where ref_2.student_id2 LIKE
-- 1446648412
 ref_1.student_id2) then ref_1.student_id2 else ref_1.student_id2 end
             as c2, 
          ref_1.student_id as c3
        from 
          students as ref_1
        where EXISTS (
          select  
              ref_1.student_id2 as c0, 
              ref_3.student_id as c1, 
              74 as c2, 
              ref_1.student_id2 as c3
            from 
              students as ref_3
            where (((1=1)) 
                or (ref_1.student_id =
-- 1779289672
 ref_1.student_id)) 
              and (ref_3.student_id !=
-- 242588954
 ref_3.student_id))) as subq_0
  where (EXISTS (
      select  
          ref_4.student_id2 as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id2 as c2, 
          ref_4.student_id as c3, 
          subq_0.c0 as c4, 
          subq_0.c2 as c5, 
          subq_0.c0 as c6, 
          ref_4.student_id as c7, 
          subq_0.c1 as c8
        from 
          students as ref_4
        where subq_0.c3 !=
-- 242588954
 ref_4.student_id)) 
    or (subq_0.c0 is not NULL))
select  
    subq_2.c4 as c0, 
    subq_1.c2 as c1, 
    cast(coalesce(ref_8.student_id2,
      (select student_id2 from students)
        ) as TEXT) as c2
  from 
    students as ref_5
          left join students as ref_6
          on ((EXISTS (
                select  
                    ref_5.student_id as c0, 
                    ref_7.c0 as c1, 
                    ref_5.student_id as c2, 
                    ref_6.student_id2 as c3
                  from 
                    jennifer_0 as ref_7
                  where (ref_5.student_id2 LIKE
-- 1446648412
 ref_6.student_id2) 
                    and (ref_5.student_id is NULL))) 
              and ((1<>1)))
        inner join students as ref_8
        on ((ref_6.student_id >
-- 1528806445
 (select student_id from students)
                ) 
            and (ref_8.student_id is NULL))
      left join (select  
              ref_9.c5 as c0, 
              ref_9.c6 as c1, 
              ref_9.c9 as c2, 
              ref_9.c9 as c3, 
              ref_9.c1 as c4, 
              ref_9.c6 as c5
            from 
              jennifer_1 as ref_9
            where (ref_9.c9 =
-- 1779289672
 ref_9.c0) 
              and ((1=1))) as subq_1
        left join (select  
              ref_10.student_id as c0, 
              (select student_id from students)
                 as c1, 
              ref_10.student_id as c2, 
              ref_10.student_id as c3, 
              ref_10.student_id2 as c4, 
              ref_10.student_id2 as c5, 
              ref_10.student_id2 as c6, 
              ref_10.student_id as c7
            from 
              students as ref_10
            where (ref_10.student_id MOD
-- 695466127
 ref_10.student_id) 
              and (ref_10.student_id is not NULL)) as subq_2
        on ((subq_2.c2 ==
-- 1916250774
 subq_2.c1) 
            or (subq_2.c7 >
-- 1528806445
 subq_1.c3))
      on ((1=1))
  where ref_8.student_id is not NULL
