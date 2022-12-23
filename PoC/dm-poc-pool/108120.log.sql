WITH 
jennifer_0 AS (select  
    subq_0.c7 as c0, 
    subq_0.c7 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id2 as c1, 
                  ref_0.student_id as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id2 as c5
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1941690360
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id2 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7
        from 
          students as ref_0
        where ref_0.student_id2 is NULL) as subq_0
  where case when subq_0.c0 >=
-- 1450956042
 subq_0.c3 then subq_0.c0 else subq_0.c0 end
       =
-- 337453826
 subq_0.c0), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    5 as c1, 
    ref_4.student_id2 as c2, 
    subq_2.c3 as c3, 
    ref_4.student_id2 as c4, 
    subq_1.c0 as c5, 
    ref_4.student_id as c6, 
    (select student_id2 from students)
       as c7, 
    ref_4.student_id2 as c8, 
    case when subq_1.c0 !=
-- 733053144
 subq_2.c3 then ref_4.student_id else ref_4.student_id end
       as c9, 
    case when ((select student_id2 from students)
             LIKE
-- 847228023
 subq_2.c0) 
        and ((select student_id from students)
             =
-- 337453826
 subq_2.c0) then subq_1.c0 else subq_1.c0 end
       as c10, 
    subq_1.c0 as c11
  from 
    (select  
            ref_2.student_id as c0
          from 
            students as ref_2
          where ref_2.student_id !=
-- 733053144
 ref_2.student_id) as subq_1
      inner join (select  
              ref_3.student_id as c0, 
              ref_3.student_id2 as c1, 
              ref_3.student_id2 as c2, 
              (select student_id from students)
                 as c3
            from 
              students as ref_3
            where ref_3.student_id >
-- 1780172261
 ref_3.student_id) as subq_2
        inner join students as ref_4
        on (ref_4.student_id2 LIKE
-- 1516266761
 ref_4.student_id2)
      on (((EXISTS (
              select  
                  subq_2.c2 as c0
                from 
                  students as ref_5
                where ref_5.student_id2 is NULL)) 
            and (subq_2.c3 >
-- 1780172261
 cast(null as DOUBLE))) 
          or (ref_4.student_id !=
-- 733053144
 subq_1.c0))
  where ((1<>1)) 
    or (EXISTS (
      select  
          ref_9.student_id2 as c0, 
          subq_1.c0 as c1, 
          ref_7.student_id2 as c2, 
          subq_1.c0 as c3, 
          subq_2.c3 as c4, 
          ref_6.student_id2 as c5, 
          ref_8.student_id2 as c6, 
          ref_9.student_id2 as c7, 
          ref_7.student_id2 as c8
        from 
          students as ref_6
            right join students as ref_7
                inner join students as ref_8
                on (subq_2.c0 >
-- 1780172261
 subq_1.c0)
              inner join students as ref_9
              on ((EXISTS (
                    select  
                        ref_8.student_id as c0, 
                        ref_4.student_id as c1, 
                        ref_10.student_id as c2, 
                        ref_9.student_id2 as c3, 
                        ref_8.student_id as c4, 
                        35 as c5
                      from 
                        students as ref_10
                      where subq_2.c1 LIKE
-- 1516266761
 ref_7.student_id2)) 
                  and (EXISTS (
                    select  
                        (select student_id2 from students)
                           as c0, 
                        subq_1.c0 as c1, 
                        subq_1.c0 as c2, 
                        ref_7.student_id as c3, 
                        59 as c4, 
                        ref_11.student_id2 as c5, 
                        subq_2.c1 as c6, 
                        ref_8.student_id2 as c7, 
                        ref_8.student_id2 as c8, 
                        ref_9.student_id2 as c9
                      from 
                        students as ref_11
                      where EXISTS (
                        select  
                            ref_4.student_id2 as c0, 
                            ref_4.student_id as c1, 
                            subq_2.c3 as c2, 
                            ref_9.student_id2 as c3
                          from 
                            students as ref_12
                          where ref_4.student_id2 is NULL))))
            on ((EXISTS (
                  select  
                      subq_1.c0 as c0, 
                      ref_7.student_id2 as c1, 
                      ref_4.student_id2 as c2
                    from 
                      students as ref_13
                    where (ref_6.student_id2 is NULL) 
                      or ((1=1)))) 
                or (ref_9.student_id LIKE
-- 1941690360
 subq_2.c0))
        where (1<>1)))), 

jennifer_2 AS (select  
    ref_14.student_id2 as c0, 
    ref_14.student_id as c1
  from 
    students as ref_14
  where ref_14.student_id >=
-- 1450956042
 ref_14.student_id)
select  
    subq_4.c0 as c0, 
    subq_3.c0 as c1, 
    subq_4.c0 as c2, 
    subq_4.c0 as c3
  from 
    students as ref_15
        left join (select  
              ref_16.student_id2 as c0, 
              ref_16.student_id2 as c1, 
              ref_16.student_id as c2, 
              ref_16.student_id as c3, 
              ref_16.student_id2 as c4, 
              ref_16.student_id as c5, 
              ref_16.student_id as c6, 
              ref_16.student_id2 as c7
            from 
              students as ref_16
            where ref_16.student_id is NULL) as subq_3
        on ((ref_15.student_id =
-- 337453826
 subq_3.c5) 
            or (ref_15.student_id is not NULL))
      left join (select  
            ref_17.c0 as c0
          from 
            jennifer_2 as ref_17
          where cast(null as DOUBLE) LIKE
-- 410409117
 ref_17.c0) as subq_4
      on ((1<>1))
  where (subq_3.c6 !=
-- 733053144
 ref_15.student_id) 
    and (EXISTS (
      select  
          ref_21.c1 as c0, 
          ref_18.c3 as c1
        from 
          jennifer_1 as ref_18
              inner join jennifer_0 as ref_19
              on (subq_3.c6 ==
-- 1081174232
 ref_18.c6)
            right join students as ref_20
              right join jennifer_2 as ref_21
              on ((1<>1))
            on (ref_18.c6 ==
-- 1081174232
 ref_18.c11)
        where ref_18.c10 MOD
-- 1866000081
 ref_21.c1))
