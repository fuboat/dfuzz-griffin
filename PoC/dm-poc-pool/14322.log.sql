WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when (cast(null as DOUBLE) MOD
-- 1649709016
 ref_0.student_id) 
              and (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_1.student_id as c1, 
                    ref_0.student_id as c2, 
                    ref_0.student_id as c3, 
                    ref_1.student_id as c4, 
                    ref_0.student_id as c5, 
                    ref_0.student_id as c6, 
                    ref_1.student_id as c7, 
                    ref_0.student_id as c8, 
                    ref_1.student_id as c9, 
                    ref_0.student_id as c10, 
                    ref_0.student_id as c11
                  from 
                    students as ref_1
                  where ref_1.student_id LIKE
-- 2025554010
 cast(null as DOUBLE))) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id is NULL) as subq_0
  where EXISTS (
    select  
        ref_2.student_id as c0, 
        ref_3.student_id as c1, 
        ref_2.student_id as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7
      from 
        students as ref_2
          left join students as ref_3
          on (subq_0.c0 >=
-- 670752506
 ref_3.student_id)
      where ref_2.student_id <=
-- 1891252715
 ref_3.student_id)), 

jennifer_1 AS (select  
    ref_5.student_id as c0, 
    51 as c1, 
    ref_6.student_id as c2
  from 
    students as ref_4
        left join students as ref_5
        on (ref_5.student_id ==
-- 1435218189
 ref_5.student_id)
      right join students as ref_6
      on ((ref_5.student_id >
-- 1135771559
 (select student_id from students)
              ) 
          and (ref_5.student_id >=
-- 670752506
 ref_5.student_id))
  where ref_6.student_id ==
-- 1435218189
 ref_4.student_id), 

jennifer_2 AS (select  
    ref_7.student_id as c0, 
    ref_7.student_id as c1, 
    ref_7.student_id as c2, 
    case when ref_7.student_id ==
-- 1435218189
 ref_7.student_id then ref_7.student_id else ref_7.student_id end
       as c3, 
    ref_7.student_id as c4, 
    ref_7.student_id as c5, 
    ref_7.student_id as c6, 
    ref_7.student_id as c7, 
    ref_7.student_id as c8, 
    COS
-- 803590181
(
      cast(REGEXP_INSTR
-- 270754552
(
        cast(ref_7.student_id as DOUBLE),
        cast(ref_7.student_id as DOUBLE)) as DOUBLE)) as c9, 
    ref_7.student_id as c10, 
    ref_7.student_id as c11
  from 
    students as ref_7
  where ref_7.student_id >
-- 1135771559
 ref_7.student_id), 

jennifer_3 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          ref_8.student_id as c0, 
          ref_8.student_id as c1
        from 
          students as ref_8
        where (ref_8.student_id <>
-- 1250801052
 ref_8.student_id) 
          or (ref_8.student_id >
-- 1135771559
 ref_8.student_id)) as subq_1
  where ((1<>1)) 
    and ((select student_id from students)
         >
-- 1135771559
 subq_1.c1))
select  
    ref_13.c0 as c0, 
    ref_25.c1 as c1
  from 
    (select  
              (select student_id from students)
                 as c0, 
              ref_9.c1 as c1
            from 
              jennifer_1 as ref_9
            where ref_9.c0 <=
-- 1891252715
 ref_9.c0) as subq_2
        right join jennifer_1 as ref_10
        on (subq_2.c0 = ref_10.c0 )
      left join jennifer_3 as ref_11
              left join students as ref_12
                right join jennifer_0 as ref_13
                on (ref_12.student_id = ref_13.c0 )
              on (ref_12.student_id MOD
-- 1649709016
 ref_12.student_id)
            inner join students as ref_14
                  inner join students as ref_15
                  on ((ref_14.student_id >
-- 1135771559
 ref_14.student_id) 
                      or (cast(null as DOUBLE) <
-- 245798898
 ref_14.student_id))
                inner join students as ref_16
                  inner join jennifer_3 as ref_17
                  on ((1<>1))
                on (EXISTS (
                    select  
                        ref_18.c9 as c0
                      from 
                        jennifer_2 as ref_18
                      where (1<>1)))
              inner join students as ref_19
                right join students as ref_20
                  right join students as ref_21
                  on (EXISTS (
                      select  
                          24 as c0, 
                          ref_21.student_id as c1, 
                          ref_20.student_id as c2, 
                          ref_22.student_id as c3
                        from 
                          students as ref_22
                        where (EXISTS (
                            select  
                                ref_22.student_id as c0, 
                                ref_23.c2 as c1, 
                                ref_21.student_id as c2, 
                                ref_20.student_id as c3, 
                                ref_22.student_id as c4, 
                                ref_21.student_id as c5, 
                                ref_21.student_id as c6, 
                                ref_20.student_id as c7, 
                                ref_20.student_id as c8
                              from 
                                jennifer_1 as ref_23
                              where (ref_21.student_id ==
-- 1435218189
 ref_21.student_id) 
                                and (ref_20.student_id ==
-- 1435218189
 ref_22.student_id))) 
                          or (cast(null as DOUBLE) <=
-- 1891252715
 ref_20.student_id)))
                on ((1<>1))
              on (ref_15.student_id =
-- 452825171
 ref_14.student_id)
            on (ref_12.student_id is NULL)
          right join jennifer_1 as ref_24
          on (ref_15.student_id = ref_24.c0 )
        inner join jennifer_0 as ref_25
        on (((1=1)) 
            or (ref_25.c1 >
-- 1135771559
 ref_25.c1))
      on ((ref_11.c0 MOD
-- 1649709016
 ref_11.c0) 
          or (ref_24.c2 =
-- 452825171
 (select student_id from students)
              ))
  where ((ref_13.c0 !=
-- 174515334
 ref_20.student_id) 
      or (ref_24.c0 <
-- 245798898
 ref_20.student_id)) 
    and ((1<>1))
