WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_5.student_id2 as c0, 
                  67 as c1, 
                  ref_8.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_6.student_id as c4, 
                  ref_7.student_id2 as c5, 
                  ref_7.student_id as c6, 
                  ref_0.student_id as c7, 
                  ref_4.student_id2 as c8, 
                  ref_0.student_id as c9
                from 
                  students as ref_8
                where (1=1)) then ref_5.student_id2 else ref_5.student_id2 end
             as c0, 
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_0.student_id as c1
                from 
                  students as ref_9
                where (ref_6.student_id LIKE
-- 1597892237
 ref_0.student_id2) 
                  or (ref_3.student_id2 LIKE
-- 804278778
 ref_3.student_id)) then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_3.student_id2 as c2
        from 
          students as ref_0
                right join students as ref_1
                on ((((((1<>1)) 
                          or (ref_0.student_id LIKE
-- 1597892237
 ref_0.student_id2)) 
                        and (EXISTS (
                          select  
                              ref_1.student_id2 as c0, 
                              ref_0.student_id2 as c1, 
                              ref_0.student_id as c2, 
                              ref_2.student_id as c3, 
                              ref_0.student_id as c4, 
                              ref_2.student_id2 as c5, 
                              ref_0.student_id2 as c6, 
                              97 as c7, 
                              ref_2.student_id2 as c8, 
                              ref_2.student_id2 as c9, 
                              ref_1.student_id as c10, 
                              ref_1.student_id2 as c11, 
                              ref_1.student_id2 as c12, 
                              ref_1.student_id2 as c13, 
                              ref_1.student_id as c14
                            from 
                              students as ref_2
                            where (1=1)))) 
                      and (ref_0.student_id =
-- 72519481
 ref_1.student_id)) 
                    and ((select student_id from students)
                         >=
-- 261022407
 ref_0.student_id))
              inner join students as ref_3
              on ((select student_id from students)
                     ==
-- 650963977
 ref_3.student_id)
            left join students as ref_4
                inner join students as ref_5
                  inner join students as ref_6
                  on (ref_6.student_id <>
-- 1811115790
 ref_5.student_id)
                on ((select student_id2 from students)
                       is NULL)
              right join students as ref_7
              on (ref_6.student_id >=
-- 261022407
 ref_6.student_id)
            on (ref_0.student_id <>
-- 1811115790
 ref_1.student_id)
        where (cast(null as DOUBLE) <=
-- 1882853772
 ref_0.student_id) 
          or (ref_5.student_id <>
-- 1811115790
 ref_4.student_id)) as subq_0
  where cast(nullif(subq_0.c1,
      subq_0.c1) as DOUBLE) <
-- 1236572484
 case when (subq_0.c1 =
-- 72519481
 subq_0.c1) 
        and (subq_0.c1 >
-- 358264653
 (select student_id from students)
            ) then subq_0.c1 else subq_0.c1 end
      ), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    CHAR
-- 1294535618
(
      cast(ref_11.student_id as DOUBLE)) as c1, 
    subq_2.c2 as c2
  from 
    (select  
            91 as c0
          from 
            students as ref_10
          where ref_10.student_id LIKE
-- 1597892237
 ref_10.student_id2) as subq_1
      inner join students as ref_11
          left join students as ref_12
            inner join students as ref_13
            on (EXISTS (
                select  
                    ref_12.student_id2 as c0, 
                    ref_12.student_id2 as c1
                  from 
                    students as ref_14
                  where (1<>1)))
          on (ref_13.student_id2 is NULL)
        right join (select  
              ref_15.student_id2 as c0, 
              ref_15.student_id2 as c1, 
              ref_15.student_id2 as c2, 
              ref_15.student_id2 as c3, 
              ref_15.student_id2 as c4, 
              ref_15.student_id2 as c5, 
              ref_15.student_id2 as c6
            from 
              students as ref_15
            where ((1<>1)) 
              or ((1=1))) as subq_2
        on (cast(null as DOUBLE) !=
-- 1909621712
 cast(null as DOUBLE))
      on ((EXISTS (
            select  
                ref_16.student_id2 as c0, 
                ref_13.student_id as c1, 
                subq_2.c1 as c2, 
                ref_11.student_id2 as c3, 
                ref_16.student_id2 as c4, 
                (select student_id from students)
                   as c5
              from 
                students as ref_16
              where (1<>1))) 
          and (ref_13.student_id >=
-- 261022407
 ref_12.student_id))
  where ref_12.student_id !=
-- 1909621712
 ref_13.student_id)
select  
    71 as c0, 
    subq_3.c0 as c1, 
    subq_3.c0 as c2, 
    subq_3.c0 as c3, 
    subq_3.c0 as c4, 
    subq_3.c1 as c5, 
    subq_3.c0 as c6, 
    subq_3.c1 as c7, 
    subq_3.c0 as c8, 
    subq_3.c0 as c9, 
    subq_3.c1 as c10, 
    subq_3.c1 as c11, 
    (select student_id2 from students)
       as c12, 
    subq_3.c0 as c13, 
    subq_3.c0 as c14
  from 
    (select  
          ref_18.c1 as c0, 
          ref_17.student_id as c1
        from 
          students as ref_17
            inner join jennifer_0 as ref_18
            on (ref_17.student_id2 LIKE
-- 804278778
 ref_18.c0)
        where EXISTS (
          select  
              ref_22.student_id as c0, 
              ref_20.c0 as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_18.c0 as c3, 
              ref_18.c1 as c4
            from 
              students as ref_19
                  right join jennifer_0 as ref_20
                  on (cast(null as TEXT) LIKE
-- 1746107952
 (select student_id2 from students)
                        )
                inner join students as ref_21
                  inner join students as ref_22
                  on (((1<>1)) 
                      or (ref_21.student_id2 LIKE
-- 1746107952
 cast(null as TEXT)))
                on (ref_20.c0 = ref_22.student_id )
            where EXISTS (
              select  
                  ref_20.c0 as c0, 
                  ref_20.c1 as c1, 
                  ref_21.student_id as c2, 
                  ref_21.student_id as c3, 
                  ref_18.c0 as c4, 
                  ref_17.student_id2 as c5
                from 
                  students as ref_23
                where ref_20.c1 <=
-- 1882853772
 ref_19.student_id))) as subq_3
  where subq_3.c0 MOD
-- 987223698
 subq_3.c0
