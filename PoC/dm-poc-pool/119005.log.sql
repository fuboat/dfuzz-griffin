WITH 
jennifer_0 AS (select  
    34 as c0
  from 
    students as ref_0
  where ref_0.student_id LIKE
-- 252818718
 ref_0.student_id2), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    87 as c1, 
    (select student_id from students)
       as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    LCASE
-- 419237027
(
      cast(subq_0.c0 as DOUBLE)) as c8
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_1.student_id as c1, 
                    ref_1.student_id as c2, 
                    ref_2.student_id2 as c3, 
                    ref_2.student_id2 as c4, 
                    ref_2.student_id as c5, 
                    ref_2.student_id as c6, 
                    ref_2.student_id as c7, 
                    ref_1.student_id as c8
                  from 
                    students as ref_2
                  where EXISTS (
                    select  
                        ref_3.student_id as c0, 
                        ref_2.student_id as c1, 
                        ref_1.student_id as c2, 
                        ref_2.student_id as c3, 
                        ref_3.student_id2 as c4, 
                        8 as c5, 
                        ref_1.student_id2 as c6, 
                        ref_3.student_id2 as c7, 
                        ref_3.student_id2 as c8, 
                        ref_2.student_id as c9, 
                        ref_1.student_id as c10, 
                        ref_2.student_id2 as c11, 
                        ref_3.student_id as c12
                      from 
                        students as ref_3
                      where (EXISTS (
                          select  
                              ref_1.student_id2 as c0, 
                              ref_1.student_id2 as c1, 
                              ref_2.student_id as c2, 
                              ref_4.student_id2 as c3, 
                              ref_1.student_id as c4
                            from 
                              students as ref_4
                            where ((ref_3.student_id2 LIKE
-- 2111866225
 ref_1.student_id2) 
                                or (ref_3.student_id2 LIKE
-- 2111866225
 ref_1.student_id2)) 
                              and (ref_2.student_id2 is not NULL))) 
                        and (ref_3.student_id >
-- 1368676368
 ref_3.student_id)))) 
              and (((1=1)) 
                and (EXISTS (
                  select  
                      ref_5.student_id as c0
                    from 
                      students as ref_5
                    where ref_1.student_id LIKE
-- 252818718
 ref_1.student_id2))) then ref_1.student_id else ref_1.student_id end
             as c0
        from 
          students as ref_1
        where ref_1.student_id >=
-- 1273707662
 ref_1.student_id) as subq_0
  where (subq_0.c0 MOD
-- 1772054180
 SUBSTR
-- 2131591804
(
        cast(subq_0.c0 as DOUBLE),
        cast(subq_0.c0 as DOUBLE))) 
    and (EXISTS (
      select  
          subq_0.c0 as c0, 
          subq_1.c6 as c1, 
          subq_0.c0 as c2
        from 
          (select  
                ref_6.student_id as c0, 
                subq_0.c0 as c1, 
                subq_0.c0 as c2, 
                subq_0.c0 as c3, 
                ref_6.student_id as c4, 
                34 as c5, 
                subq_0.c0 as c6, 
                subq_0.c0 as c7
              from 
                students as ref_6
              where EXISTS (
                select  
                    subq_0.c0 as c0, 
                    subq_0.c0 as c1, 
                    ref_6.student_id2 as c2
                  from 
                    students as ref_7
                  where cast(null as DOUBLE) LIKE
-- 1392042210
 ref_7.student_id)) as subq_1
        where EXISTS (
          select  
              subq_0.c0 as c0, 
              subq_0.c0 as c1, 
              ref_8.student_id2 as c2, 
              subq_1.c7 as c3
            from 
              students as ref_8
            where cast(null as DOUBLE) <
-- 1420169790
 subq_1.c1)))), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c1 as c2, 
    subq_2.c1 as c3, 
    subq_2.c1 as c4, 
    subq_2.c1 as c5, 
    subq_2.c1 as c6
  from 
    (select  
          ref_9.student_id as c0, 
          ref_9.student_id2 as c1
        from 
          students as ref_9
        where ref_9.student_id2 is not NULL) as subq_2
  where (1=1)), 

jennifer_3 AS (select  
    subq_3.c4 as c0, 
    ref_14.student_id2 as c1, 
    ref_14.student_id2 as c2, 
    57 as c3, 
    case when (1=1) then ref_14.student_id else ref_14.student_id end
       as c4, 
    ref_15.student_id as c5, 
    ref_14.student_id as c6, 
    subq_3.c3 as c7, 
    ref_15.student_id2 as c8, 
    ref_14.student_id as c9, 
    ref_14.student_id as c10, 
    subq_3.c4 as c11
  from 
    (select  
            ref_12.student_id2 as c0, 
            ref_10.student_id2 as c1, 
            ref_10.student_id2 as c2, 
            ref_10.student_id2 as c3, 
            ref_13.student_id2 as c4
          from 
            students as ref_10
                inner join students as ref_11
                  right join students as ref_12
                  on ((1=1))
                on (ref_10.student_id2 LIKE
-- 111343390
 ref_10.student_id)
              inner join students as ref_13
              on (((1=1)) 
                  and (ref_10.student_id >
-- 1368676368
 ref_12.student_id))
          where ref_13.student_id >
-- 1368676368
 ref_12.student_id) as subq_3
      left join students as ref_14
        right join students as ref_15
        on (ref_14.student_id = ref_15.student_id )
      on (ref_15.student_id MOD
-- 1772054180
 ref_14.student_id)
  where ref_14.student_id <=
-- 460431190
 ref_15.student_id)
select  
    ref_19.c8 as c0, 
    ref_18.c2 as c1
  from 
    (select  
            60 as c0, 
            ref_16.c1 as c1
          from 
            jennifer_2 as ref_16
          where ref_16.c1 LIKE
-- 252818718
 ref_16.c2) as subq_4
      inner join jennifer_1 as ref_17
            left join jennifer_3 as ref_18
            on (ref_17.c6 is not NULL)
          right join jennifer_1 as ref_19
          on (ref_18.c9 is NULL)
        inner join students as ref_20
        on ((1<>1))
      on ((subq_4.c1 !=
-- 652055793
 ref_17.c5) 
          and (ref_17.c2 =
-- 815859315
 ref_17.c7))
  where ref_19.c0 !=
-- 652055793
 ref_20.student_id
