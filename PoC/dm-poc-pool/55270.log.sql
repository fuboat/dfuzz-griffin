WITH 
jennifer_0 AS (select  
    subq_1.c2 as c0, 
    subq_1.c2 as c1, 
    subq_1.c2 as c2, 
    subq_1.c1 as c3
  from 
    (select  
          subq_0.c4 as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  subq_0.c0 as c1
                from 
                  students as ref_1
                where (subq_0.c5 LIKE
-- 287617471
 subq_0.c3) 
                  or (subq_0.c4 LIKE
-- 130651648
 subq_0.c5)) then subq_0.c2 else subq_0.c2 end
             as c1, 
          subq_0.c0 as c2
        from 
          (select  
                77 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id2 as c4, 
                ref_0.student_id2 as c5
              from 
                students as ref_0
              where 6 is NULL) as subq_0
        where subq_0.c2 is not NULL) as subq_1
  where EXISTS (
    select  
        subq_1.c1 as c0, 
        subq_1.c2 as c1, 
        subq_2.c1 as c2, 
        subq_2.c0 as c3, 
        subq_2.c1 as c4, 
        subq_1.c0 as c5, 
        subq_1.c0 as c6, 
        99 as c7, 
        subq_2.c1 as c8, 
        case when subq_1.c1 !=
-- 2039788742
 subq_2.c1 then subq_2.c2 else subq_2.c2 end
           as c9, 
        subq_1.c2 as c10, 
        (select student_id from students)
           as c11
      from 
        (select  
              ref_2.student_id as c0, 
              subq_1.c1 as c1, 
              ref_2.student_id2 as c2
            from 
              students as ref_2
            where subq_1.c1 >=
-- 921881557
 ref_2.student_id) as subq_2
      where subq_1.c2 is not NULL)), 

jennifer_1 AS (select  
    ref_9.student_id2 as c0, 
    ref_3.student_id2 as c1, 
    case when ref_8.student_id <=
-- 2129285946
 ref_12.student_id then ref_5.student_id else ref_5.student_id end
       as c2
  from 
    students as ref_3
            right join students as ref_4
              left join students as ref_5
              on (ref_4.student_id !=
-- 2039788742
 ref_4.student_id)
            on ((1=1))
          right join students as ref_6
          on (ref_4.student_id2 LIKE
-- 130651648
 ref_4.student_id2)
        inner join students as ref_7
            right join students as ref_8
            on ((ref_7.student_id <
-- 641263347
 ref_8.student_id) 
                or (((1<>1)) 
                  and ((ref_7.student_id >=
-- 921881557
 ref_7.student_id) 
                    and (ref_8.student_id is NULL))))
          left join students as ref_9
          on (ref_7.student_id LIKE
-- 1281177503
 ref_7.student_id2)
        on (ref_9.student_id !=
-- 2039788742
 ref_6.student_id)
      right join students as ref_10
        left join students as ref_11
          right join students as ref_12
          on ((ref_11.student_id >=
-- 921881557
 ref_12.student_id) 
              or (ref_11.student_id ==
-- 1599340755
 ref_11.student_id))
        on (ref_11.student_id >
-- 1797745971
 ref_11.student_id)
      on (ref_10.student_id <=
-- 2129285946
 (select student_id from students)
            )
  where ref_4.student_id !=
-- 2039788742
 case when ref_11.student_id >
-- 1797745971
 ref_12.student_id then ref_5.student_id else ref_5.student_id end
      ), 

jennifer_2 AS (select  
    (select student_id from students)
       as c0, 
    ref_14.student_id2 as c1, 
    ref_13.student_id as c2, 
    ref_13.student_id2 as c3, 
    SUBSTR
-- 1879222665
(
      cast(ref_14.student_id2 as TEXT),
      cast(ref_13.student_id as DOUBLE)) as c4, 
    ref_14.student_id as c5, 
    ref_13.student_id as c6, 
    ref_14.student_id2 as c7, 
    ref_13.student_id2 as c8, 
    ref_14.student_id2 as c9, 
    ref_14.student_id2 as c10, 
    ref_14.student_id as c11
  from 
    students as ref_13
      inner join students as ref_14
      on (ref_14.student_id LIKE
-- 1281177503
 cast(null as TEXT))
  where ref_14.student_id LIKE
-- 2116019425
 ref_13.student_id)
select  
    ref_20.c2 as c0, 
    ref_15.student_id2 as c1, 
    ref_19.student_id as c2, 
    ref_19.student_id as c3, 
    ref_16.student_id2 as c4, 
    ref_20.c2 as c5, 
    cast(nullif(ref_19.student_id,
      ref_15.student_id) as DOUBLE) as c6, 
    ref_19.student_id2 as c7
  from 
    students as ref_15
        left join students as ref_16
          right join jennifer_0 as ref_17
          on (ref_16.student_id = ref_17.c3 )
        on ((ref_15.student_id >
-- 1797745971
 ref_17.c3) 
            and ((ref_17.c3 <>
-- 944411965
 ref_15.student_id) 
              and (ref_16.student_id LIKE
-- 2116019425
 ref_15.student_id)))
      right join students as ref_18
        left join students as ref_19
          inner join jennifer_0 as ref_20
          on ((ref_19.student_id2 LIKE
-- 130651648
 ref_19.student_id2) 
              or (ref_19.student_id2 LIKE
-- 130651648
 ref_19.student_id2))
        on ((1<>1))
      on ((1=1))
  where (ref_15.student_id LIKE
-- 2116019425
 ref_17.c3) 
    and ((1=1))
