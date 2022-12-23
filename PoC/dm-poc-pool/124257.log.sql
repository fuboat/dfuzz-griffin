WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0
  from 
    (select  
            (select student_id2 from students)
               as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id as c4, 
            ref_0.student_id2 as c5, 
            ref_0.student_id2 as c6
          from 
            students as ref_0
          where (EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id2 as c2, 
                  ref_1.student_id as c3, 
                  ref_1.student_id2 as c4, 
                  51 as c5, 
                  ref_1.student_id as c6, 
                  ref_1.student_id as c7, 
                  ref_1.student_id2 as c8
                from 
                  students as ref_1
                where (((1<>1)) 
                    or (ref_0.student_id LIKE
-- 604209675
 ref_1.student_id)) 
                  or (cast(null as DOUBLE) <=
-- 1774700216
 ref_0.student_id))) 
            and (ref_0.student_id =
-- 303256490
 ref_0.student_id)) as subq_0
      inner join students as ref_2
      on (subq_0.c3 <
-- 1354205010
 ref_2.student_id)
  where ref_2.student_id LIKE
-- 604209675
 (select student_id from students)
      ), 

jennifer_1 AS (select  
    ref_3.student_id2 as c0, 
    33 as c1
  from 
    students as ref_3
        inner join (select  
              ref_4.student_id2 as c0, 
              1 as c1, 
              ref_4.student_id as c2
            from 
              students as ref_4
            where (1<>1)) as subq_1
        on ((1=1))
      left join students as ref_5
      on (((ref_3.student_id2 is not NULL) 
            and (subq_1.c2 =
-- 303256490
 ref_3.student_id)) 
          or (ref_5.student_id ==
-- 1504573876
 ref_5.student_id))
  where ref_3.student_id LIKE
-- 126769166
 ref_5.student_id2), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    57 as c2, 
    subq_2.c0 as c3, 
    subq_2.c0 as c4
  from 
    (select  
          ref_6.student_id as c0
        from 
          students as ref_6
        where ((1<>1)) 
          or ((((ref_6.student_id is NULL) 
                or ((1=1))) 
              and (ref_6.student_id2 LIKE
-- 1336720835
 ref_6.student_id)) 
            or ((1<>1)))) as subq_2
  where (1<>1)), 

jennifer_3 AS (select  
    subq_3.c4 as c0, 
    subq_3.c6 as c1, 
    subq_3.c3 as c2, 
    (select student_id2 from students)
       as c3, 
    case when subq_3.c2 =
-- 303256490
 subq_3.c6 then subq_3.c7 else subq_3.c7 end
       as c4, 
    subq_3.c1 as c5, 
    case when subq_3.c7 LIKE
-- 604209675
 subq_3.c7 then subq_3.c6 else subq_3.c6 end
       as c6, 
    subq_3.c6 as c7, 
    subq_3.c1 as c8
  from 
    (select  
          ref_7.student_id2 as c0, 
          ref_7.student_id as c1, 
          ref_7.student_id as c2, 
          ref_7.student_id2 as c3, 
          case when EXISTS (
              select  
                  ref_7.student_id as c0
                from 
                  students as ref_8
                where ref_7.student_id2 LIKE
-- 1336720835
 ref_7.student_id) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c4, 
          ref_7.student_id2 as c5, 
          ref_7.student_id as c6, 
          ref_7.student_id as c7, 
          ref_7.student_id as c8
        from 
          students as ref_7
        where ref_7.student_id <
-- 1354205010
 ref_7.student_id) as subq_3
  where case when (subq_3.c4 is not NULL) 
        and ((subq_3.c8 >=
-- 1825680229
 subq_3.c7) 
          and (EXISTS (
            select  
                ref_9.student_id2 as c0
              from 
                students as ref_9
                  inner join students as ref_10
                  on (subq_3.c6 ==
-- 1504573876
 subq_3.c8)
              where ref_9.student_id ==
-- 1504573876
 subq_3.c8))) then case when EXISTS (
          select  
              ref_11.student_id as c0, 
              ref_11.student_id2 as c1, 
              ref_11.student_id2 as c2, 
              subq_3.c8 as c3
            from 
              students as ref_11
            where EXISTS (
              select  
                  ref_11.student_id as c0, 
                  ref_11.student_id2 as c1, 
                  subq_3.c7 as c2, 
                  ref_11.student_id2 as c3, 
                  ref_12.student_id2 as c4, 
                  ref_11.student_id2 as c5, 
                  ref_12.student_id2 as c6, 
                  ref_11.student_id as c7, 
                  subq_3.c0 as c8
                from 
                  students as ref_12
                where (subq_3.c8 is not NULL) 
                  or ((1<>1)))) then subq_3.c4 else subq_3.c4 end
         else case when EXISTS (
          select  
              ref_11.student_id as c0, 
              ref_11.student_id2 as c1, 
              ref_11.student_id2 as c2, 
              subq_3.c8 as c3
            from 
              students as ref_11
            where EXISTS (
              select  
                  ref_11.student_id as c0, 
                  ref_11.student_id2 as c1, 
                  subq_3.c7 as c2, 
                  ref_11.student_id2 as c3, 
                  ref_12.student_id2 as c4, 
                  ref_11.student_id2 as c5, 
                  ref_12.student_id2 as c6, 
                  ref_11.student_id as c7, 
                  subq_3.c0 as c8
                from 
                  students as ref_12
                where (subq_3.c8 is not NULL) 
                  or ((1<>1)))) then subq_3.c4 else subq_3.c4 end
         end
       is NULL), 

jennifer_4 AS (select  
    subq_4.c0 as c0, 
    case when subq_4.c4 <
-- 1354205010
 subq_4.c4 then subq_4.c4 else subq_4.c4 end
       as c1, 
    subq_4.c0 as c2, 
    HEX
-- 2030246831
(
      cast(subq_4.c3 as TEXT)) as c3, 
    subq_4.c2 as c4, 
    subq_4.c2 as c5, 
    REPEAT
-- 288858256
(
      cast(subq_4.c4 as DOUBLE),
      cast(subq_4.c4 as DOUBLE)) as c6, 
    subq_4.c2 as c7, 
    subq_4.c0 as c8
  from 
    (select  
          ref_13.student_id2 as c0, 
          ref_13.student_id2 as c1, 
          ref_13.student_id as c2, 
          ref_13.student_id2 as c3, 
          ref_13.student_id as c4
        from 
          students as ref_13
        where ref_13.student_id <=
-- 1774700216
 ref_13.student_id) as subq_4
  where (subq_4.c4 LIKE
-- 604209675
 subq_4.c2) 
    or (subq_4.c4 is not NULL))
select  
    subq_5.c12 as c0, 
    subq_5.c12 as c1, 
    subq_5.c12 as c2, 
    subq_5.c2 as c3, 
    subq_5.c11 as c4, 
    subq_5.c1 as c5, 
    subq_5.c1 as c6, 
    subq_5.c12 as c7, 
    subq_5.c1 as c8, 
    (select student_id2 from students)
       as c9, 
    subq_5.c13 as c10, 
    subq_5.c12 as c11
  from 
    (select  
          ref_14.c1 as c0, 
          ref_14.c0 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_14.c1 as c3, 
          ref_14.c0 as c4, 
          ref_14.c0 as c5, 
          88 as c6, 
          ref_14.c0 as c7, 
          ref_14.c0 as c8, 
          ref_14.c1 as c9, 
          ref_14.c1 as c10, 
          ref_14.c0 as c11, 
          ref_14.c1 as c12, 
          ref_14.c0 as c13, 
          case when ref_14.c1 is not NULL then ref_14.c1 else ref_14.c1 end
             as c14, 
          ref_14.c0 as c15, 
          ref_14.c1 as c16
        from 
          jennifer_1 as ref_14
        where EXISTS (
          select  
              ref_15.c8 as c0, 
              ref_15.c1 as c1, 
              ref_14.c1 as c2
            from 
              jennifer_3 as ref_15
            where cast(null as DOUBLE) >
-- 1597070757
 ref_15.c6)) as subq_5
  where cast(nullif(cast(null as DOUBLE),
      LPAD
-- 1002414583
(
        cast(subq_5.c4 as TEXT),
        cast(cast(null as DOUBLE) as DOUBLE))) as DOUBLE) <
-- 1354205010
 cast(null as DOUBLE)
