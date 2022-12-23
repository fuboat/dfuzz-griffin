WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    subq_0.c0 as c5, 
    case when subq_0.c1 !=
-- 464837581
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
       as c6, 
    ROUND
-- 1824700010
(
      cast(subq_0.c0 as TEXT)) as c7, 
    cast(coalesce(subq_0.c1,
      subq_0.c1) as DOUBLE) as c8, 
    subq_0.c1 as c9, 
    (select student_id from students)
       as c10, 
    subq_0.c1 as c11, 
    subq_0.c0 as c12, 
    subq_0.c0 as c13, 
    subq_0.c0 as c14, 
    subq_0.c1 as c15, 
    subq_0.c0 as c16
  from 
    (select  
          case when ref_1.student_id ==
-- 1031207394
 ref_0.student_id then ref_1.student_id2 else ref_1.student_id2 end
             as c0, 
          case when (ref_0.student_id <>
-- 1764892438
 ref_1.student_id) 
              or (EXISTS (
                select  
                    ref_2.student_id as c0, 
                    ref_2.student_id as c1, 
                    35 as c2, 
                    ref_2.student_id as c3, 
                    ref_1.student_id as c4, 
                    ref_0.student_id2 as c5
                  from 
                    students as ref_2
                  where (EXISTS (
                      select  
                          ref_1.student_id2 as c0, 
                          ref_2.student_id as c1, 
                          ref_2.student_id as c2, 
                          ref_3.student_id2 as c3, 
                          ref_1.student_id as c4, 
                          ref_1.student_id as c5, 
                          ref_0.student_id2 as c6, 
                          ref_1.student_id as c7, 
                          ref_3.student_id as c8, 
                          ref_2.student_id2 as c9
                        from 
                          students as ref_3
                        where ref_1.student_id LIKE
-- 1623804486
 (select student_id2 from students)
                            )) 
                    and (((1<>1)) 
                      or (ref_2.student_id LIKE
-- 1623804486
 ref_2.student_id2)))) then ref_1.student_id else ref_1.student_id end
             as c1
        from 
          students as ref_0
            inner join students as ref_1
            on (ref_0.student_id = ref_1.student_id )
        where (select student_id2 from students)
             LIKE
-- 110993018
 ref_1.student_id) as subq_0
  where ((subq_0.c1 LIKE
-- 2145854098
 subq_0.c1) 
      and ((subq_0.c0 is not NULL) 
        and (((subq_0.c1 >=
-- 707184680
 subq_0.c1) 
            and (((subq_0.c0 is not NULL) 
                or (subq_0.c1 <
-- 700287639
 subq_0.c1)) 
              and (EXISTS (
                select  
                    subq_0.c0 as c0, 
                    ref_4.student_id as c1, 
                    subq_0.c0 as c2, 
                    subq_0.c0 as c3, 
                    subq_0.c1 as c4, 
                    subq_0.c1 as c5, 
                    ref_4.student_id2 as c6
                  from 
                    students as ref_4
                  where ref_4.student_id =
-- 764851988
 subq_0.c1)))) 
          or (subq_0.c1 <=
-- 102524643
 subq_0.c1)))) 
    or ((subq_0.c0 is NULL) 
      and (subq_0.c1 LIKE
-- 2145854098
 subq_0.c1))), 

jennifer_1 AS (select  
    (select student_id from students)
       as c0, 
    subq_1.c6 as c1, 
    subq_1.c6 as c2, 
    subq_1.c12 as c3
  from 
    (select  
          ref_6.student_id2 as c0, 
          ref_6.student_id2 as c1, 
          ref_5.student_id2 as c2, 
          (select student_id from students)
             as c3, 
          ref_5.student_id2 as c4, 
          ref_6.student_id2 as c5, 
          ref_5.student_id as c6, 
          ref_5.student_id as c7, 
          ref_5.student_id as c8, 
          (select student_id2 from students)
             as c9, 
          ref_6.student_id2 as c10, 
          ref_5.student_id2 as c11, 
          ref_5.student_id as c12, 
          ref_5.student_id2 as c13
        from 
          students as ref_5
            inner join students as ref_6
            on ((select student_id from students)
                   is NULL)
        where ref_6.student_id LIKE
-- 1623804486
 ref_6.student_id2) as subq_1
  where subq_1.c13 is NULL)
select  
    ref_9.student_id2 as c0, 
    88 as c1, 
    ref_9.student_id2 as c2, 
    ref_7.student_id2 as c3, 
    ref_8.student_id2 as c4, 
    ref_9.student_id2 as c5, 
    ref_11.student_id as c6, 
    ref_12.c15 as c7, 
    DIFFERENCE
-- 1408960629
(
      cast(cast(coalesce(ref_15.c2,
        ref_15.c4) as DOUBLE) as DOUBLE),
      cast(ref_15.c15 as DOUBLE)) as c8, 
    ref_12.c13 as c9, 
    ref_8.student_id2 as c10, 
    cast(coalesce(ref_10.c3,
      ref_15.c15) as DOUBLE) as c11
  from 
    students as ref_7
            right join students as ref_8
            on (ref_7.student_id = ref_8.student_id )
          left join students as ref_9
            inner join jennifer_1 as ref_10
              right join students as ref_11
              on (ref_11.student_id is not NULL)
            on (((1<>1)) 
                or ((cast(null as TEXT) LIKE
-- 110993018
 ref_10.c3) 
                  or (ref_11.student_id LIKE
-- 2145854098
 ref_9.student_id)))
          on (ref_10.c0 =
-- 764851988
 cast(null as DOUBLE))
        right join jennifer_0 as ref_12
          inner join students as ref_13
          on (((ref_12.c0 LIKE
-- 110993018
 ref_12.c10) 
                and (((1<>1)) 
                  or (EXISTS (
                    select  
                        ref_12.c2 as c0
                      from 
                        students as ref_14
                      where ref_13.student_id2 LIKE
-- 2131058752
 ref_14.student_id2)))) 
              or (ref_13.student_id ==
-- 1031207394
 ref_12.c8))
        on (ref_11.student_id = ref_12.c2 )
      left join jennifer_0 as ref_15
          inner join students as ref_16
          on ((1=1))
        left join students as ref_17
        on ((1=1))
      on ((1<>1))
  where ref_11.student_id >
-- 306851320
 ref_15.c10
