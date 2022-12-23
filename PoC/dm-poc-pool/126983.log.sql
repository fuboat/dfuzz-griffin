WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    (select student_id from students)
       as c2, 
    SEC_TO_TIME
-- 2087796504
(
      cast(cast(null as DOUBLE) as DOUBLE)) as c3, 
    subq_0.c0 as c4
  from 
    (select  
          case when (ref_0.student_id MOD
-- 203684112
 ref_0.student_id) 
              or (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_0.student_id as c1, 
                    ref_0.student_id2 as c2, 
                    ref_1.student_id as c3, 
                    ref_1.student_id2 as c4, 
                    ref_0.student_id2 as c5, 
                    ref_0.student_id as c6, 
                    ref_1.student_id2 as c7, 
                    ref_1.student_id2 as c8, 
                    ref_0.student_id2 as c9, 
                    ref_0.student_id2 as c10, 
                    ref_0.student_id as c11
                  from 
                    students as ref_1
                  where ref_0.student_id LIKE
-- 1243128425
 ref_0.student_id2)) then ref_0.student_id2 else ref_0.student_id2 end
             as c0
        from 
          students as ref_0
        where ref_0.student_id >
-- 1262129793
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        ref_2.student_id2 as c0, 
        ref_2.student_id as c1, 
        subq_0.c0 as c2, 
        ref_2.student_id as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        ref_2.student_id2 as c6, 
        subq_0.c0 as c7, 
        ref_2.student_id2 as c8, 
        ref_2.student_id as c9, 
        (select student_id from students)
           as c10, 
        subq_0.c0 as c11, 
        case when (ref_2.student_id LIKE
-- 1075156181
 cast(null as DOUBLE)) 
            or (subq_0.c0 is NULL) then ref_2.student_id2 else ref_2.student_id2 end
           as c12, 
        ref_2.student_id as c13
      from 
        students as ref_2
      where ref_2.student_id MOD
-- 203684112
 ref_2.student_id))
select  
    subq_2.c2 as c0, 
    ref_10.c0 as c1, 
    ref_9.student_id as c2, 
    cast(coalesce(subq_1.c1,
      cast(nullif(SPACE
-- 163892983
(
          cast(subq_2.c1 as DOUBLE)),
        ref_9.student_id2) as TEXT)) as TEXT) as c3, 
    subq_2.c3 as c4, 
    ref_10.c0 as c5, 
    ref_9.student_id as c6, 
    ref_11.student_id2 as c7
  from 
    (select  
            ref_4.student_id as c0, 
            ref_3.student_id2 as c1, 
            ref_3.student_id2 as c2, 
            ref_4.student_id2 as c3, 
            ref_4.student_id2 as c4, 
            ref_3.student_id as c5
          from 
            students as ref_3
              left join students as ref_4
              on ((EXISTS (
                    select  
                        ref_5.student_id as c0, 
                        ref_4.student_id as c1, 
                        ref_4.student_id2 as c2, 
                        ref_3.student_id2 as c3, 
                        ref_3.student_id as c4, 
                        ref_3.student_id as c5, 
                        ref_4.student_id as c6, 
                        ref_5.student_id2 as c7, 
                        ref_5.student_id2 as c8
                      from 
                        students as ref_5
                      where EXISTS (
                        select  
                            ref_6.student_id as c0, 
                            ref_5.student_id as c1, 
                            ref_6.student_id2 as c2, 
                            ref_6.student_id2 as c3, 
                            ref_6.student_id2 as c4, 
                            (select student_id from students)
                               as c5, 
                            ref_5.student_id2 as c6, 
                            ref_6.student_id as c7, 
                            (select student_id from students)
                               as c8, 
                            ref_6.student_id as c9, 
                            ref_6.student_id as c10, 
                            ref_5.student_id2 as c11, 
                            (select student_id2 from students)
                               as c12
                          from 
                            students as ref_6
                          where ref_6.student_id is NULL))) 
                  and (ref_4.student_id is NULL))
          where ref_4.student_id >=
-- 869635587
 ref_4.student_id) as subq_1
      inner join (select  
              ref_7.student_id as c0, 
              ref_7.student_id as c1, 
              ref_8.student_id2 as c2, 
              ref_8.student_id as c3, 
              ref_8.student_id2 as c4, 
              ref_7.student_id2 as c5, 
              ref_8.student_id2 as c6, 
              ref_7.student_id2 as c7, 
              ref_8.student_id2 as c8
            from 
              students as ref_7
                inner join students as ref_8
                on (ref_7.student_id ==
-- 1299707540
 ref_8.student_id)
            where ref_7.student_id2 LIKE
-- 1233530952
 ref_7.student_id2) as subq_2
        right join students as ref_9
            inner join jennifer_0 as ref_10
            on (ref_10.c2 <=
-- 940694003
 ref_9.student_id)
          left join students as ref_11
          on (ref_10.c3 = ref_11.student_id2 )
        on ((1=1))
      on ((1=1))
  where (subq_1.c1 LIKE
-- 1371195941
 subq_1.c0) 
    and ((EXISTS (
        select  
            subq_1.c1 as c0, 
            ref_12.student_id2 as c1, 
            ref_13.student_id as c2, 
            subq_1.c1 as c3
          from 
            students as ref_12
              inner join students as ref_13
              on ((ref_11.student_id2 is not NULL) 
                  or ((((1=1)) 
                      and (subq_1.c5 <
-- 1794027639
 subq_2.c0)) 
                    or ((1=1))))
          where (subq_1.c0 ==
-- 1299707540
 subq_2.c3) 
            or ((ref_9.student_id2 is not NULL) 
              or ((select student_id from students)
                   <
-- 1794027639
 subq_1.c5)))) 
      or ((1<>1)))
