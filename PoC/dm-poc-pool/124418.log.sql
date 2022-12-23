WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1, 
    subq_0.c1 as c2, 
    subq_0.c1 as c3, 
    subq_0.c0 as c4
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id2 as c2
                from 
                  students as ref_1
                where (ref_0.student_id LIKE
-- 2145854098
 (select student_id from students)
                      ) 
                  and ((ref_0.student_id LIKE
-- 1623804486
 ref_0.student_id2) 
                    or (ref_1.student_id >
-- 306851320
 ref_0.student_id))) then ref_0.student_id else ref_0.student_id end
             as c1
        from 
          students as ref_0
        where ref_0.student_id2 LIKE
-- 110993018
 ref_0.student_id) as subq_0
  where subq_0.c1 >
-- 306851320
 subq_0.c1), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    case when (subq_1.c2 is not NULL) 
        and (cast(null as DOUBLE) <
-- 700287639
 subq_1.c2) then subq_1.c1 else subq_1.c1 end
       as c1
  from 
    (select  
          ref_3.student_id as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id2 as c4, 
          ref_3.student_id2 as c5, 
          ref_3.student_id2 as c6
        from 
          students as ref_2
            inner join students as ref_3
            on (ref_2.student_id = ref_3.student_id )
        where ref_3.student_id <
-- 700287639
 (select student_id from students)
            ) as subq_1
  where subq_1.c0 >
-- 306851320
 subq_1.c2), 

jennifer_2 AS (select  
    ref_4.student_id as c0, 
    58 as c1, 
    ref_4.student_id2 as c2, 
    91 as c3, 
    LOG
-- 1942481690
(
      cast(ref_4.student_id as DOUBLE)) as c4, 
    ref_4.student_id2 as c5
  from 
    students as ref_4
  where (ref_4.student_id2 LIKE
-- 2131058752
 ref_4.student_id2) 
    or (ref_4.student_id >
-- 306851320
 ref_4.student_id))
select  
    subq_2.c0 as c0, 
    99 as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    subq_2.c0 as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6
  from 
    (select  
          ref_6.c1 as c0
        from 
          students as ref_5
            left join jennifer_0 as ref_6
              left join jennifer_0 as ref_7
              on (ref_6.c0 <=
-- 102524643
 ref_7.c1)
            on ((1=1))
        where (1=1)) as subq_2
  where cast(null as DOUBLE) !=
-- 464837581
 cast(null as DOUBLE)
