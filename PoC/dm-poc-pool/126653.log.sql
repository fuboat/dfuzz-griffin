WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    79 as c1, 
    subq_0.c2 as c2, 
    subq_0.c2 as c3, 
    subq_0.c0 as c4, 
    subq_0.c2 as c5, 
    subq_0.c3 as c6, 
    (select student_id from students)
       as c7, 
    subq_0.c3 as c8, 
    subq_0.c0 as c9, 
    subq_0.c1 as c10
  from 
    (select  
          10 as c0, 
          ref_0.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id as c1
                from 
                  students as ref_1
                where ref_0.student_id2 LIKE
-- 110993018
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c2, 
          cast(coalesce(ref_0.student_id,
            ref_0.student_id) as DOUBLE) as c3
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_3.student_id2 as c0, 
              ref_2.student_id as c1, 
              ref_3.student_id as c2, 
              ref_2.student_id2 as c3, 
              ref_0.student_id as c4
            from 
              students as ref_2
                  inner join students as ref_3
                  on (ref_3.student_id2 is NULL)
                inner join students as ref_4
                on (ref_2.student_id <=
-- 102524643
 ref_3.student_id)
            where (1=1))) as subq_0
  where case when subq_0.c1 LIKE
-- 110993018
 subq_0.c2 then case when (subq_0.c2 <
-- 700287639
 subq_0.c2) 
          or (subq_0.c3 ==
-- 1031207394
 subq_0.c3) then subq_0.c3 else subq_0.c3 end
         else case when (subq_0.c2 <
-- 700287639
 subq_0.c2) 
          or (subq_0.c3 ==
-- 1031207394
 subq_0.c3) then subq_0.c3 else subq_0.c3 end
         end
       >=
-- 707184680
 (select student_id from students)
      )
select  
    subq_1.c3 as c0
  from 
    (select  
          ref_6.c3 as c0, 
          ref_8.student_id2 as c1, 
          ref_7.student_id as c2, 
          ref_7.student_id as c3, 
          ref_8.student_id as c4, 
          12 as c5, 
          ref_8.student_id2 as c6, 
          ref_6.c0 as c7, 
          ref_8.student_id2 as c8, 
          ref_5.c0 as c9, 
          ref_8.student_id2 as c10, 
          ref_6.c2 as c11, 
          ref_5.c5 as c12
        from 
          jennifer_0 as ref_5
              left join jennifer_0 as ref_6
              on (ref_5.c2 = ref_6.c2 )
            inner join students as ref_7
              inner join students as ref_8
              on ((ref_8.student_id2 is NULL) 
                  and (ref_8.student_id !=
-- 464837581
 (select student_id from students)
                      ))
            on (ref_5.c3 = ref_8.student_id )
        where ((1<>1)) 
          or (ref_7.student_id2 LIKE
-- 2131058752
 ref_8.student_id2)) as subq_1
  where cast(null as DOUBLE) =
-- 764851988
 subq_1.c4
