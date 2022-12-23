WITH 
jennifer_0 AS (select  
    LN
-- 209473567
(
      cast(subq_0.c1 as DOUBLE)) as c0, 
    subq_0.c1 as c1, 
    14 as c2
  from 
    (select  
          ref_0.student_id as c0, 
          case when ((select student_id from students)
                   is NULL) 
              and (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_1.student_id as c1, 
                    ref_0.student_id2 as c2, 
                    ref_1.student_id2 as c3
                  from 
                    students as ref_1
                  where ref_1.student_id2 LIKE
-- 2131058752
 ref_1.student_id2)) then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
        where ref_0.student_id =
-- 764851988
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        subq_0.c1 as c0, 
        subq_1.c0 as c1, 
        subq_1.c13 as c2
      from 
        (select  
              ref_2.student_id as c0, 
              subq_0.c2 as c1, 
              subq_0.c1 as c2, 
              subq_0.c0 as c3, 
              (select student_id2 from students)
                 as c4, 
              ref_3.student_id2 as c5, 
              ref_3.student_id as c6, 
              subq_0.c2 as c7, 
              subq_0.c1 as c8, 
              subq_0.c1 as c9, 
              ref_2.student_id as c10, 
              subq_0.c1 as c11, 
              ref_3.student_id2 as c12, 
              subq_0.c0 as c13, 
              subq_0.c1 as c14, 
              85 as c15, 
              subq_0.c2 as c16
            from 
              students as ref_2
                left join students as ref_3
                on (((subq_0.c1 LIKE
-- 2145854098
 ref_2.student_id) 
                      and ((1=1))) 
                    or (25 is not NULL))
            where ((ref_3.student_id <=
-- 102524643
 ref_3.student_id) 
                and (ref_3.student_id is not NULL)) 
              and ((1=1))) as subq_1
      where (1=1)))
select  
    case when subq_2.c3 >
-- 306851320
 subq_2.c2 then ref_5.student_id else ref_5.student_id end
       as c0, 
    79 as c1, 
    subq_2.c2 as c2, 
    subq_2.c2 as c3, 
    ref_7.c0 as c4
  from 
    students as ref_4
        right join students as ref_5
            inner join students as ref_6
            on (ref_5.student_id is NULL)
          inner join jennifer_0 as ref_7
            right join jennifer_0 as ref_8
            on (ref_8.c1 is not NULL)
          on (ref_6.student_id is not NULL)
        on (ref_4.student_id = ref_8.c1 )
      inner join (select  
            ref_9.student_id2 as c0, 
            ref_9.student_id as c1, 
            ref_9.student_id as c2, 
            (select student_id from students)
               as c3
          from 
            students as ref_9
          where cast(null as TEXT) LIKE
-- 110993018
 ref_9.student_id) as subq_2
      on (ref_7.c1 <=
-- 102524643
 (select student_id from students)
            )
  where ref_6.student_id >
-- 306851320
 subq_2.c2
