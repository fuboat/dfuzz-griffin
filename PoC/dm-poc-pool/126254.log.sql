WITH 
jennifer_0 AS (select  
    subq_0.c6 as c0, 
    subq_0.c0 as c1, 
    subq_0.c7 as c2, 
    (select student_id2 from students)
       as c3, 
    subq_0.c6 as c4, 
    subq_0.c8 as c5, 
    subq_0.c4 as c6, 
    subq_0.c1 as c7, 
    subq_0.c7 as c8, 
    subq_0.c3 as c9, 
    subq_0.c3 as c10, 
    subq_0.c4 as c11, 
    case when subq_0.c0 is NULL then subq_0.c4 else subq_0.c4 end
       as c12, 
    subq_0.c3 as c13, 
    subq_0.c8 as c14
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          ref_0.student_id as c4, 
          ref_1.student_id2 as c5, 
          86 as c6, 
          ref_2.student_id as c7, 
          case when EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  ref_0.student_id2 as c1, 
                  ref_1.student_id as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id as c4, 
                  ref_1.student_id2 as c5
                from 
                  students as ref_3
                where ref_3.student_id LIKE
-- 1895861096
 ref_2.student_id) then ref_1.student_id else ref_1.student_id end
             as c8
        from 
          students as ref_0
              left join students as ref_1
              on (ref_1.student_id2 LIKE
-- 90421335
 ref_1.student_id)
            left join students as ref_2
            on (ref_2.student_id !=
-- 1655440581
 cast(null as DOUBLE))
        where (ref_0.student_id <=
-- 1022185703
 ref_2.student_id) 
          and (ref_2.student_id is not NULL)) as subq_0
  where EXISTS (
    select  
        subq_0.c7 as c0, 
        subq_0.c8 as c1, 
        LAST_DAY
-- 866882815
(
          cast(subq_0.c0 as DOUBLE)) as c2, 
        subq_0.c7 as c3, 
        ref_4.student_id as c4, 
        subq_0.c4 as c5
      from 
        students as ref_4
      where subq_0.c8 <>
-- 1214259954
 subq_0.c4)), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1, 
    case when subq_1.c1 is not NULL then subq_1.c1 else subq_1.c1 end
       as c2, 
    (select student_id2 from students)
       as c3, 
    (select student_id2 from students)
       as c4
  from 
    (select  
          ref_6.student_id as c0, 
          ref_6.student_id as c1
        from 
          students as ref_5
            left join students as ref_6
                right join students as ref_7
                on (ref_7.student_id2 is not NULL)
              right join students as ref_8
                right join students as ref_9
                on (((1<>1)) 
                    and (ref_8.student_id ==
-- 1570635726
 ref_8.student_id))
              on (ref_8.student_id is NULL)
            on (ref_5.student_id = ref_7.student_id )
        where ref_8.student_id2 LIKE
-- 90421335
 ref_7.student_id) as subq_1
  where cast(coalesce(subq_1.c1,
      subq_1.c1) as DOUBLE) LIKE
-- 1895861096
 subq_1.c0)
select  
    subq_2.c0 as c0, 
    (select student_id2 from students)
       as c1, 
    TRIM
-- 1281542088
(
      cast(subq_2.c4 as DOUBLE)) as c2, 
    87 as c3
  from 
    (select  
          ref_11.c5 as c0, 
          ref_11.c5 as c1, 
          ref_10.c1 as c2, 
          ref_10.c5 as c3, 
          ref_11.c12 as c4, 
          ref_11.c4 as c5, 
          ref_11.c14 as c6, 
          ref_10.c0 as c7, 
          ref_11.c0 as c8, 
          case when (1=1) then ref_10.c13 else ref_10.c13 end
             as c9, 
          ref_11.c5 as c10, 
          ref_11.c5 as c11, 
          ref_10.c5 as c12
        from 
          jennifer_0 as ref_10
            inner join jennifer_0 as ref_11
            on (ref_10.c6 >
-- 387485478
 (select student_id from students)
                  )
        where ref_10.c12 <=
-- 1022185703
 cast(null as DOUBLE)) as subq_2
  where (1=1)
