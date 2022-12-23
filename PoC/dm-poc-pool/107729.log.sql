WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ref_0.student_id as c1, 
    ref_0.student_id2 as c2
  from 
    students as ref_0
  where ((ref_0.student_id <
-- 1390583223
 ref_0.student_id) 
      or ((1=1))) 
    or (cast(null as DOUBLE) <=
-- 722222428
 ref_0.student_id)), 

jennifer_1 AS (select  
    subq_0.c2 as c0
  from 
    students as ref_1
      inner join (select  
            ref_4.student_id2 as c0, 
            ref_4.student_id as c1, 
            ref_2.student_id as c2, 
            ref_2.student_id as c3, 
            ref_3.student_id as c4, 
            ref_2.student_id as c5
          from 
            students as ref_2
                right join students as ref_3
                on (ref_3.student_id2 LIKE
-- 1199346827
 ref_2.student_id2)
              right join students as ref_4
              on (EXISTS (
                  select  
                      ref_5.student_id as c0, 
                      ref_4.student_id2 as c1
                    from 
                      students as ref_5
                    where EXISTS (
                      select  
                          48 as c0, 
                          ref_3.student_id as c1, 
                          ref_5.student_id2 as c2, 
                          (select student_id2 from students)
                             as c3, 
                          ref_4.student_id as c4, 
                          96 as c5, 
                          ref_4.student_id as c6, 
                          ref_2.student_id2 as c7, 
                          ref_3.student_id as c8, 
                          ref_6.student_id2 as c9, 
                          ref_2.student_id2 as c10, 
                          ref_5.student_id as c11, 
                          ref_6.student_id as c12, 
                          ref_5.student_id as c13, 
                          ref_6.student_id2 as c14, 
                          ref_2.student_id as c15, 
                          ref_2.student_id2 as c16, 
                          ref_2.student_id as c17, 
                          ref_3.student_id as c18, 
                          ref_6.student_id as c19, 
                          ref_5.student_id as c20, 
                          ref_4.student_id2 as c21, 
                          ref_2.student_id2 as c22, 
                          ref_5.student_id2 as c23
                        from 
                          students as ref_6
                        where ref_4.student_id ==
-- 599967501
 ref_6.student_id)))
          where ref_4.student_id LIKE
-- 1318484696
 ref_4.student_id2) as subq_0
      on ((select student_id from students)
             is not NULL)
  where subq_0.c5 <=
-- 722222428
 subq_0.c1), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    case when (select student_id2 from students)
           is NULL then subq_1.c0 else subq_1.c0 end
       as c1, 
    subq_1.c1 as c2, 
    subq_1.c1 as c3
  from 
    (select  
          ref_7.student_id as c0, 
          case when (ref_7.student_id MOD
-- 900529168
 ref_7.student_id) 
              or ((EXISTS (
                  select  
                      ref_7.student_id as c0, 
                      ref_8.student_id as c1, 
                      ref_7.student_id as c2, 
                      ref_8.student_id2 as c3, 
                      ref_7.student_id2 as c4, 
                      ref_8.student_id as c5, 
                      ref_8.student_id2 as c6, 
                      ref_7.student_id2 as c7, 
                      ref_8.student_id as c8, 
                      ref_7.student_id as c9, 
                      ref_8.student_id as c10
                    from 
                      students as ref_8
                    where ref_7.student_id2 LIKE
-- 1199346827
 ref_8.student_id2)) 
                and (ref_7.student_id >
-- 1813519606
 ref_7.student_id)) then ref_7.student_id else ref_7.student_id end
             as c1
        from 
          students as ref_7
        where (ref_7.student_id >
-- 1813519606
 ref_7.student_id) 
          or (ref_7.student_id <>
-- 612991719
 ref_7.student_id)) as subq_1
  where ((select student_id from students)
         !=
-- 1003424864
 case when subq_1.c0 <=
-- 722222428
 subq_1.c1 then subq_1.c0 else subq_1.c0 end
        ) 
    and ((subq_1.c1 <
-- 1390583223
 subq_1.c1) 
      and (subq_1.c1 is NULL))), 

jennifer_3 AS (select  
    subq_2.c5 as c0
  from 
    (select  
          ref_11.student_id2 as c0, 
          ref_9.student_id2 as c1, 
          ref_9.student_id as c2, 
          4 as c3, 
          44 as c4, 
          ref_11.student_id as c5, 
          ref_11.student_id as c6, 
          (select student_id2 from students)
             as c7, 
          ref_11.student_id as c8, 
          ref_9.student_id as c9, 
          ref_11.student_id2 as c10
        from 
          students as ref_9
            inner join students as ref_10
              inner join students as ref_11
              on (ref_11.student_id MOD
-- 900529168
 ref_10.student_id)
            on (ref_11.student_id is NULL)
        where ref_9.student_id2 is not NULL) as subq_2
  where cast(null as DOUBLE) >
-- 1813519606
 (select student_id from students)
      ), 

jennifer_4 AS (select  
    case when subq_3.c1 is not NULL then subq_3.c1 else subq_3.c1 end
       as c0, 
    subq_3.c1 as c1
  from 
    (select  
          ref_14.student_id as c0, 
          ref_12.student_id as c1
        from 
          students as ref_12
            inner join students as ref_13
              right join students as ref_14
              on ((ref_14.student_id <=
-- 722222428
 ref_13.student_id) 
                  or (ref_13.student_id >=
-- 426765221
 ref_13.student_id))
            on (ref_12.student_id2 LIKE
-- 203429128
 ref_13.student_id)
        where (ref_13.student_id !=
-- 1003424864
 ref_13.student_id) 
          or (ref_13.student_id <=
-- 722222428
 ref_12.student_id)) as subq_3
  where subq_3.c0 is NULL)
select  
    ref_16.student_id as c0, 
    14 as c1, 
    ref_16.student_id as c2, 
    ref_16.student_id as c3, 
    ref_16.student_id2 as c4, 
    ref_15.c0 as c5, 
    subq_4.c1 as c6, 
    subq_4.c0 as c7
  from 
    jennifer_1 as ref_15
        left join students as ref_16
        on ((1=1))
      inner join (select  
            ref_17.c2 as c0, 
            ref_17.c2 as c1, 
            ref_17.c0 as c2
          from 
            jennifer_2 as ref_17
          where (ref_17.c1 LIKE
-- 316880017
 ref_17.c1) 
            or ((EXISTS (
                select  
                    (select student_id2 from students)
                       as c0, 
                    30 as c1, 
                    ref_17.c1 as c2, 
                    ref_17.c0 as c3, 
                    ref_17.c0 as c4, 
                    ref_18.student_id2 as c5, 
                    (select student_id2 from students)
                       as c6, 
                    ref_17.c1 as c7, 
                    ref_18.student_id2 as c8
                  from 
                    students as ref_18
                  where ref_17.c0 <
-- 1390583223
 ref_18.student_id)) 
              or (ref_17.c1 ==
-- 599967501
 ref_17.c3))) as subq_4
      on ((1<>1))
  where cast(coalesce(subq_4.c1,
      case when (subq_4.c0 LIKE
-- 1318484696
 ref_16.student_id2) 
          or (subq_4.c1 is NULL) then subq_4.c2 else subq_4.c2 end
        ) as DOUBLE) is NULL
