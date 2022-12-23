WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c2 as c1
  from 
    (select  
          39 as c0, 
          ref_1.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_2.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_1.student_id as c3, 
                  ref_1.student_id2 as c4, 
                  ref_1.student_id2 as c5, 
                  ref_0.student_id2 as c6
                from 
                  students as ref_2
                where (ref_2.student_id <>
-- 1668949550
 ref_2.student_id) 
                  and ((ref_0.student_id LIKE
-- 1424018007
 ref_2.student_id) 
                    and (ref_1.student_id2 LIKE
-- 468053591
 ref_0.student_id2))) then ref_1.student_id else ref_1.student_id end
             as c5, 
          ref_1.student_id2 as c6
        from 
          students as ref_0
            right join students as ref_1
            on (ref_0.student_id !=
-- 2100753548
 ref_1.student_id)
        where ref_0.student_id <=
-- 336991416
 ref_0.student_id) as subq_0
  where ((subq_0.c5 <=
-- 336991416
 subq_0.c5) 
      and (case when (1<>1) then subq_0.c5 else subq_0.c5 end
           MOD
-- 329888963
 subq_0.c5)) 
    or (subq_0.c6 LIKE
-- 1727516294
 subq_0.c5)), 

jennifer_1 AS (select  
    ref_4.student_id2 as c0, 
    ref_8.student_id2 as c1, 
    ref_4.student_id2 as c2, 
    ref_4.student_id2 as c3, 
    ref_3.student_id as c4, 
    case when EXISTS (
        select  
            ref_17.student_id2 as c0, 
            ref_4.student_id2 as c1, 
            ref_16.student_id2 as c2, 
            (select student_id2 from students)
               as c3, 
            ref_17.student_id2 as c4, 
            (select student_id2 from students)
               as c5, 
            ref_17.student_id as c6
          from 
            students as ref_17
          where ref_17.student_id MOD
-- 329888963
 ref_3.student_id) then ref_12.student_id else ref_12.student_id end
       as c5, 
    ref_8.student_id2 as c6, 
    ref_3.student_id as c7, 
    cast(coalesce(ref_6.student_id,
      ref_6.student_id) as DOUBLE) as c8, 
    ref_5.student_id as c9
  from 
    students as ref_3
      right join students as ref_4
              right join students as ref_5
                inner join students as ref_6
                on (EXISTS (
                    select  
                        ref_5.student_id2 as c0, 
                        (select student_id2 from students)
                           as c1, 
                        (select student_id from students)
                           as c2, 
                        ref_5.student_id as c3, 
                        ref_6.student_id as c4, 
                        ref_7.student_id2 as c5, 
                        (select student_id from students)
                           as c6, 
                        92 as c7, 
                        ref_7.student_id as c8, 
                        ref_7.student_id as c9, 
                        ref_6.student_id2 as c10, 
                        ref_5.student_id2 as c11, 
                        ref_7.student_id2 as c12, 
                        ref_5.student_id2 as c13, 
                        ref_5.student_id as c14, 
                        ref_6.student_id as c15, 
                        ref_6.student_id as c16, 
                        ref_5.student_id as c17, 
                        ref_5.student_id as c18, 
                        ref_6.student_id as c19, 
                        ref_6.student_id2 as c20, 
                        ref_5.student_id as c21
                      from 
                        students as ref_7
                      where (1<>1)))
              on (ref_5.student_id >=
-- 285024698
 ref_6.student_id)
            right join students as ref_8
            on ((ref_8.student_id LIKE
-- 1424018007
 ref_6.student_id) 
                or ((EXISTS (
                    select  
                        ref_6.student_id as c0, 
                        ref_9.student_id as c1, 
                        ref_5.student_id2 as c2, 
                        ref_6.student_id2 as c3, 
                        ref_6.student_id as c4, 
                        ref_6.student_id2 as c5, 
                        ref_6.student_id as c6, 
                        ref_6.student_id as c7, 
                        ref_9.student_id2 as c8, 
                        ref_4.student_id2 as c9, 
                        36 as c10, 
                        ref_6.student_id as c11, 
                        ref_6.student_id as c12, 
                        (select student_id from students)
                           as c13, 
                        ref_4.student_id as c14, 
                        ref_4.student_id as c15, 
                        ref_4.student_id2 as c16, 
                        ref_8.student_id as c17
                      from 
                        students as ref_9
                      where EXISTS (
                        select  
                            ref_5.student_id as c0, 
                            ref_10.student_id2 as c1, 
                            ref_6.student_id as c2, 
                            ref_9.student_id2 as c3, 
                            ref_5.student_id2 as c4, 
                            ref_6.student_id2 as c5
                          from 
                            students as ref_10
                          where ref_10.student_id LIKE
-- 1424018007
 (select student_id from students)
                              ))) 
                  or (EXISTS (
                    select  
                        ref_6.student_id as c0, 
                        ref_11.student_id2 as c1, 
                        ref_8.student_id as c2, 
                        ref_6.student_id as c3, 
                        ref_5.student_id as c4, 
                        (select student_id from students)
                           as c5
                      from 
                        students as ref_11
                      where (ref_4.student_id <
-- 2120802306
 ref_8.student_id) 
                        or ((1<>1))))))
          inner join students as ref_12
              inner join students as ref_13
              on (((cast(null as DOUBLE) MOD
-- 329888963
 ref_13.student_id) 
                    and (ref_13.student_id >
-- 587131384
 ref_13.student_id)) 
                  and ((1=1)))
            right join students as ref_14
            on ((1<>1))
          on (((1=1)) 
              and (EXISTS (
                select  
                    ref_13.student_id as c0, 
                    ref_5.student_id2 as c1, 
                    32 as c2
                  from 
                    students as ref_15
                  where ref_4.student_id LIKE
-- 911317112
 ref_12.student_id2)))
        inner join students as ref_16
        on ((ref_5.student_id >
-- 587131384
 ref_13.student_id) 
            or ((1=1)))
      on (ref_6.student_id =
-- 1818573068
 ref_16.student_id)
  where ((1=1)) 
    or (ref_6.student_id2 LIKE
-- 1727516294
 ref_8.student_id)), 

jennifer_2 AS (select  
    subq_1.c2 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          ref_18.student_id2 as c0, 
          ref_18.student_id2 as c1, 
          case when (select student_id from students)
                 <>
-- 1668949550
 ref_18.student_id then ref_18.student_id else ref_18.student_id end
             as c2
        from 
          students as ref_18
        where ref_18.student_id MOD
-- 329888963
 ref_18.student_id) as subq_1
  where cast(null as DOUBLE) !=
-- 2100753548
 cast(coalesce(subq_1.c2,
      subq_1.c2) as DOUBLE)), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1
  from 
    (select  
          ref_19.student_id as c0
        from 
          students as ref_19
        where case when ref_19.student_id =
-- 1818573068
 ref_19.student_id then ref_19.student_id else ref_19.student_id end
             MOD
-- 329888963
 ref_19.student_id) as subq_2
  where subq_2.c0 is NULL), 

jennifer_4 AS (select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1
  from 
    (select  
          ref_20.student_id2 as c0
        from 
          students as ref_20
        where ref_20.student_id ==
-- 1218374183
 ref_20.student_id) as subq_3
  where ((select student_id from students)
         <>
-- 1668949550
 cast(nullif((select student_id from students)
          ,
        cast(null as DOUBLE)) as DOUBLE)) 
    and ((1<>1)))
select  
    subq_4.c1 as c0, 
    subq_4.c0 as c1, 
    subq_4.c2 as c2, 
    subq_4.c1 as c3, 
    subq_4.c0 as c4, 
    subq_4.c2 as c5, 
    subq_4.c2 as c6
  from 
    (select  
          ref_23.c1 as c0, 
          ref_24.student_id as c1, 
          ref_21.c1 as c2, 
          (select student_id2 from students)
             as c3
        from 
          jennifer_0 as ref_21
            left join jennifer_4 as ref_22
                right join jennifer_0 as ref_23
                on (ref_23.c1 is NULL)
              inner join students as ref_24
              on (ref_23.c0 ==
-- 1218374183
 ref_24.student_id)
            on (cast(null as DOUBLE) LIKE
-- 911317112
 ref_21.c1)
        where ref_21.c0 !=
-- 2100753548
 ref_24.student_id) as subq_4
  where subq_4.c1 >
-- 587131384
 (select student_id from students)
      
