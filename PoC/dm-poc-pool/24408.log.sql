WITH 
jennifer_0 AS (select  
    LEAST
-- 336472033
(
      cast(cast(coalesce((select student_id2 from students)
          ,
        (select student_id2 from students)
          ) as TEXT) as TEXT),
      cast(subq_0.c0 as DOUBLE)) as c0
  from 
    (select  
          ref_0.student_id as c0
        from 
          students as ref_0
        where ((ref_0.student_id =
-- 1932649716
 cast(null as DOUBLE)) 
            or ((1=1))) 
          and (ref_0.student_id LIKE
-- 1622595011
 ref_0.student_id)) as subq_0
  where (subq_0.c0 =
-- 1932649716
 subq_0.c0) 
    and (subq_0.c0 ==
-- 606189876
 subq_0.c0)), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_1.c2 as c2, 
    subq_1.c3 as c3, 
    subq_1.c2 as c4, 
    subq_1.c0 as c5, 
    subq_1.c3 as c6
  from 
    (select  
            ref_3.student_id as c0, 
            ref_2.student_id2 as c1, 
            ref_1.student_id2 as c2, 
            ref_2.student_id2 as c3
          from 
            students as ref_1
              left join students as ref_2
                  right join students as ref_3
                  on ((ref_2.student_id2 is not NULL) 
                      and (EXISTS (
                        select  
                            ref_4.student_id as c0, 
                            ref_4.student_id as c1, 
                            ref_3.student_id as c2, 
                            ref_3.student_id2 as c3, 
                            ref_3.student_id2 as c4, 
                            ref_4.student_id as c5, 
                            ref_2.student_id as c6
                          from 
                            students as ref_4
                          where (1<>1))))
                inner join students as ref_5
                on ((1=1))
              on (ref_3.student_id <
-- 1781801511
 ref_3.student_id)
          where (EXISTS (
              select  
                  ref_5.student_id as c0, 
                  ref_6.student_id2 as c1, 
                  ref_2.student_id2 as c2, 
                  ref_6.student_id2 as c3, 
                  ref_3.student_id as c4, 
                  ref_6.student_id2 as c5, 
                  ref_2.student_id2 as c6, 
                  ref_2.student_id2 as c7, 
                  ref_6.student_id as c8
                from 
                  students as ref_6
                where ref_3.student_id2 is not NULL)) 
            and (ref_5.student_id LIKE
-- 1622595011
 ref_5.student_id)) as subq_1
      left join (select  
            ref_7.student_id2 as c0, 
            ref_7.student_id as c1, 
            ref_7.student_id2 as c2
          from 
            students as ref_7
          where ((1<>1)) 
            or (((select student_id from students)
                   >
-- 1123735140
 (select student_id from students)
                  ) 
              or (EXISTS (
                select  
                    ref_7.student_id2 as c0, 
                    ref_7.student_id as c1, 
                    ref_8.student_id2 as c2, 
                    ref_7.student_id2 as c3, 
                    ref_7.student_id as c4
                  from 
                    students as ref_8
                  where ref_8.student_id LIKE
-- 1622595011
 ref_8.student_id)))) as subq_2
      on (cast(nullif(subq_2.c1,
            subq_2.c1) as DOUBLE) <
-- 1781801511
 (select student_id from students)
            )
  where subq_2.c1 !=
-- 317457580
 case when (subq_1.c2 is NULL) 
        and (subq_2.c1 =
-- 1932649716
 subq_2.c1) then subq_2.c1 else subq_2.c1 end
      ), 

jennifer_2 AS (select  
    subq_3.c0 as c0, 
    ref_9.student_id2 as c1, 
    ref_9.student_id as c2, 
    subq_3.c1 as c3, 
    ref_10.student_id2 as c4, 
    ref_10.student_id as c5
  from 
    students as ref_9
        left join students as ref_10
        on ((1<>1))
      inner join (select  
            ref_11.student_id2 as c0, 
            ref_11.student_id2 as c1
          from 
            students as ref_11
          where ref_11.student_id !=
-- 317457580
 ref_11.student_id) as subq_3
      on ((ref_9.student_id >=
-- 2023159745
 ref_9.student_id) 
          or (5 is NULL))
  where (1<>1)), 

jennifer_3 AS (select  
    48 as c0
  from 
    (select  
          case when ((1<>1)) 
              or (EXISTS (
                select  
                    ref_12.student_id as c0, 
                    ref_13.student_id as c1, 
                    ref_12.student_id2 as c2, 
                    ref_12.student_id2 as c3, 
                    ref_12.student_id as c4, 
                    ref_12.student_id as c5
                  from 
                    students as ref_13
                  where (((1<>1)) 
                      and (EXISTS (
                        select  
                            ref_14.student_id as c0
                          from 
                            students as ref_14
                          where EXISTS (
                            select  
                                ref_13.student_id as c0, 
                                ref_14.student_id2 as c1, 
                                ref_14.student_id as c2, 
                                ref_13.student_id2 as c3, 
                                ref_14.student_id as c4, 
                                ref_13.student_id2 as c5
                              from 
                                students as ref_15
                              where ((ref_13.student_id LIKE
-- 1967787158
 ref_15.student_id2) 
                                  or (((1<>1)) 
                                    or (((ref_14.student_id LIKE
-- 1622595011
 ref_12.student_id) 
                                        or (ref_15.student_id ==
-- 606189876
 ref_14.student_id)) 
                                      or ((ref_14.student_id >
-- 1123735140
 ref_14.student_id) 
                                        or ((1<>1)))))) 
                                or (ref_14.student_id !=
-- 317457580
 ref_14.student_id))))) 
                    and (EXISTS (
                      select  
                          ref_13.student_id as c0, 
                          ref_13.student_id as c1, 
                          ref_12.student_id as c2, 
                          ref_12.student_id as c3, 
                          ref_13.student_id2 as c4, 
                          ref_13.student_id2 as c5, 
                          ref_13.student_id as c6, 
                          ref_16.student_id as c7, 
                          ref_16.student_id2 as c8, 
                          36 as c9, 
                          ref_12.student_id2 as c10, 
                          ref_13.student_id2 as c11
                        from 
                          students as ref_16
                        where ((ref_13.student_id =
-- 1932649716
 ref_16.student_id) 
                            or ((1<>1))) 
                          and (ref_13.student_id2 LIKE
-- 529508606
 ref_13.student_id2))))) then ref_12.student_id else ref_12.student_id end
             as c0
        from 
          students as ref_12
        where ref_12.student_id =
-- 1932649716
 ref_12.student_id) as subq_4
  where EXISTS (
    select  
        ref_17.student_id as c0, 
        ref_17.student_id2 as c1, 
        subq_4.c0 as c2, 
        2 as c3, 
        subq_4.c0 as c4
      from 
        students as ref_17
      where EXISTS (
        select  
            ref_18.student_id2 as c0, 
            ref_18.student_id as c1, 
            subq_4.c0 as c2, 
            ref_17.student_id as c3
          from 
            students as ref_18
              left join students as ref_19
              on (ref_19.student_id is not NULL)
          where (((((1<>1)) 
                  or (ref_18.student_id is not NULL)) 
                or ((1<>1))) 
              or (ref_17.student_id =
-- 1932649716
 ref_17.student_id)) 
            and (ref_17.student_id is not NULL))))
select  
    case when ((select student_id from students)
             ==
-- 606189876
 subq_5.c0) 
        and (subq_5.c13 !=
-- 317457580
 cast(null as DOUBLE)) then ref_26.c0 else ref_26.c0 end
       as c0, 
    ref_24.student_id as c1, 
    ref_23.c0 as c2, 
    ref_26.c0 as c3, 
    ref_20.student_id as c4
  from 
    students as ref_20
            right join students as ref_21
              left join jennifer_3 as ref_22
              on ((1<>1))
            on (((ref_21.student_id MOD
-- 353350916
 ref_21.student_id) 
                  or (ref_21.student_id LIKE
-- 1967787158
 ref_21.student_id2)) 
                or (ref_20.student_id2 is NULL))
          inner join jennifer_0 as ref_23
              right join students as ref_24
              on (ref_24.student_id <
-- 1781801511
 ref_24.student_id)
            right join jennifer_3 as ref_25
            on ((ref_24.student_id ==
-- 606189876
 ref_24.student_id) 
                or ((ref_24.student_id =
-- 1932649716
 ref_24.student_id) 
                  and (ref_24.student_id ==
-- 606189876
 ref_24.student_id)))
          on ((1<>1))
        inner join jennifer_3 as ref_26
        on (ref_26.c0 is NULL)
      right join (select  
            ref_27.student_id as c0, 
            ref_27.student_id as c1, 
            ref_27.student_id as c2, 
            (select student_id2 from students)
               as c3, 
            ref_27.student_id as c4, 
            ref_27.student_id2 as c5, 
            ref_27.student_id2 as c6, 
            ref_27.student_id2 as c7, 
            ref_27.student_id as c8, 
            ref_27.student_id as c9, 
            ref_27.student_id2 as c10, 
            ref_27.student_id2 as c11, 
            97 as c12, 
            ref_27.student_id as c13, 
            ref_27.student_id2 as c14, 
            ref_27.student_id2 as c15, 
            ref_27.student_id2 as c16, 
            ref_27.student_id2 as c17, 
            75 as c18, 
            ref_27.student_id as c19, 
            ref_27.student_id as c20, 
            ref_27.student_id2 as c21, 
            ref_27.student_id2 as c22
          from 
            students as ref_27
          where ref_27.student_id <
-- 1781801511
 ref_27.student_id) as subq_5
      on (EXISTS (
          select  
              67 as c0, 
              ref_25.c0 as c1, 
              (select student_id from students)
                 as c2, 
              (select student_id2 from students)
                 as c3, 
              ref_20.student_id as c4, 
              ref_24.student_id2 as c5, 
              ref_26.c0 as c6, 
              ref_26.c0 as c7, 
              1 as c8, 
              ref_20.student_id2 as c9, 
              ref_23.c0 as c10, 
              ref_20.student_id2 as c11, 
              ref_22.c0 as c12, 
              subq_5.c11 as c13, 
              ref_23.c0 as c14, 
              ref_24.student_id2 as c15
            from 
              jennifer_2 as ref_28
            where subq_5.c4 LIKE
-- 1622595011
 (select student_id from students)
                ))
  where subq_5.c0 LIKE
-- 1622595011
 cast(null as DOUBLE)
