WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0, 
    case when subq_0.c4 is not NULL then subq_0.c4 else subq_0.c4 end
       as c1, 
    subq_0.c9 as c2, 
    DEGREES
-- 484753642
(
      cast(subq_0.c1 as DOUBLE)) as c3, 
    OCTET_LENGTH
-- 2045733237
(
      cast(cast(coalesce(subq_0.c0,
        subq_0.c3) as TEXT) as TEXT)) as c4, 
    subq_0.c6 as c5
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id as c5, 
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_1.student_id as c2, 
                  ref_1.student_id as c3, 
                  ref_1.student_id as c4, 
                  (select student_id2 from students)
                     as c5
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 126769166
 cast(null as TEXT)) then ref_0.student_id2 else ref_0.student_id2 end
             as c6, 
          (select student_id2 from students)
             as c7, 
          UNHEX
-- 92520269
(
            cast(ref_0.student_id2 as TEXT)) as c8, 
          ref_0.student_id2 as c9
        from 
          students as ref_0
        where (select student_id2 from students)
             LIKE
-- 1336720835
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        ref_2.student_id as c0, 
        ref_3.student_id2 as c1, 
        IDENT_INCR
-- 285264398
(
          cast(subq_0.c6 as TEXT)) as c2, 
        subq_0.c2 as c3, 
        subq_0.c6 as c4, 
        ref_3.student_id as c5, 
        ref_3.student_id as c6, 
        ref_3.student_id2 as c7, 
        case when ref_3.student_id >=
-- 1825680229
 subq_0.c4 then ref_2.student_id2 else ref_2.student_id2 end
           as c8, 
        case when ref_3.student_id !=
-- 545089965
 subq_0.c5 then subq_0.c8 else subq_0.c8 end
           as c9
      from 
        students as ref_2
          right join students as ref_3
          on ((select student_id from students)
                 >=
-- 1825680229
 ref_3.student_id)
      where ref_2.student_id2 is NULL)), 

jennifer_1 AS (select  
    (select student_id2 from students)
       as c0
  from 
    (select  
            ref_4.student_id as c0
          from 
            students as ref_4
          where ref_4.student_id2 LIKE
-- 1336720835
 ref_4.student_id) as subq_1
      inner join students as ref_5
        inner join students as ref_6
          left join students as ref_7
          on (ref_7.student_id !=
-- 545089965
 ref_7.student_id)
        on (ref_5.student_id = ref_6.student_id )
      on (ref_7.student_id ==
-- 1504573876
 ref_6.student_id)
  where ref_5.student_id ==
-- 1504573876
 subq_1.c0)
select  
    ref_10.student_id2 as c0
  from 
    (select  
            ref_8.student_id2 as c0, 
            ref_8.student_id as c1, 
            (select student_id2 from students)
               as c2, 
            ref_8.student_id2 as c3, 
            ref_8.student_id2 as c4, 
            ref_8.student_id as c5, 
            ref_8.student_id as c6, 
            ref_8.student_id2 as c7, 
            ref_8.student_id2 as c8, 
            ref_8.student_id2 as c9, 
            ref_8.student_id2 as c10
          from 
            students as ref_8
          where ref_8.student_id >
-- 1597070757
 ref_8.student_id) as subq_2
      left join students as ref_9
              inner join students as ref_10
              on (ref_9.student_id = ref_10.student_id )
            left join jennifer_0 as ref_11
            on (ref_11.c2 LIKE
-- 1336720835
 ref_11.c0)
          inner join jennifer_1 as ref_12
          on (ref_11.c4 !=
-- 545089965
 ref_11.c4)
        inner join jennifer_0 as ref_13
        on (((1<>1)) 
            or (ref_11.c4 >
-- 1597070757
 ref_11.c0))
      on (ref_10.student_id <
-- 1354205010
 ref_13.c1)
  where subq_2.c5 ==
-- 1504573876
 subq_2.c5
