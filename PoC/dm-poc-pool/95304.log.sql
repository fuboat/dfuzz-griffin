WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0
  from 
    students as ref_0
        right join (select  
              ref_1.student_id as c0, 
              ref_2.student_id2 as c1, 
              ref_2.student_id2 as c2, 
              ref_1.student_id2 as c3, 
              ref_2.student_id2 as c4, 
              ref_1.student_id2 as c5, 
              (select student_id from students)
                 as c6, 
              ref_1.student_id as c7, 
              ref_2.student_id as c8, 
              ref_1.student_id2 as c9, 
              ref_2.student_id as c10, 
              ref_1.student_id as c11, 
              ref_2.student_id as c12, 
              ref_1.student_id as c13, 
              ref_1.student_id as c14, 
              ref_2.student_id2 as c15, 
              89 as c16, 
              ref_2.student_id2 as c17, 
              ref_1.student_id2 as c18
            from 
              students as ref_1
                right join students as ref_2
                on (48 is not NULL)
            where (ref_2.student_id <>
-- 1211649477
 ref_1.student_id) 
              and (ref_2.student_id2 is not NULL)) as subq_0
        on (cast(null as DOUBLE) >=
-- 982200918
 (select student_id from students)
              )
      inner join students as ref_3
      on ((1=1))
  where ((ref_0.student_id >=
-- 982200918
 subq_0.c11) 
      and (subq_0.c8 !=
-- 2003632499
 subq_0.c10)) 
    and (subq_0.c11 <
-- 222534640
 UNIX_TIMESTAMP
-- 1111410482
(
        cast((select student_id2 from students)
           as TEXT)))), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    (select student_id from students)
       as c1, 
    subq_1.c2 as c2
  from 
    (select  
          case when (ref_5.student_id2 is NULL) 
              or (EXISTS (
                select  
                    ref_5.student_id as c0, 
                    ref_5.student_id as c1, 
                    ref_4.student_id as c2, 
                    ref_7.student_id as c3, 
                    ref_5.student_id as c4, 
                    ref_7.student_id as c5, 
                    ref_7.student_id as c6, 
                    ref_6.student_id as c7
                  from 
                    students as ref_7
                  where (ref_7.student_id >=
-- 982200918
 ref_5.student_id) 
                    or (ref_7.student_id LIKE
-- 1579537642
 ref_6.student_id2))) then ref_4.student_id else ref_4.student_id end
             as c0, 
          (select student_id2 from students)
             as c1, 
          ref_6.student_id as c2, 
          ref_4.student_id2 as c3, 
          ref_4.student_id as c4
        from 
          students as ref_4
            right join students as ref_5
              inner join students as ref_6
              on ((ref_6.student_id !=
-- 2003632499
 ref_6.student_id) 
                  or (ref_6.student_id2 LIKE
-- 1685662164
 ref_5.student_id))
            on ((ref_4.student_id MOD
-- 499414756
 ref_5.student_id) 
                or (((1<>1)) 
                  and (ref_6.student_id <
-- 222534640
 ref_6.student_id)))
        where ref_6.student_id ==
-- 996548869
 ref_4.student_id) as subq_1
  where subq_1.c0 <=
-- 1358072012
 case when subq_1.c0 !=
-- 2003632499
 cast(null as DOUBLE) then case when (EXISTS (
            select  
                subq_1.c1 as c0, 
                subq_1.c0 as c1, 
                subq_1.c2 as c2, 
                ref_8.student_id2 as c3, 
                subq_1.c2 as c4, 
                subq_1.c0 as c5, 
                subq_1.c3 as c6, 
                (select student_id from students)
                   as c7, 
                subq_1.c4 as c8
              from 
                students as ref_8
              where ((1=1)) 
                or (cast(null as DOUBLE) ==
-- 996548869
 subq_1.c0))) 
          or ((subq_1.c1 LIKE
-- 900347851
 subq_1.c1) 
            and ((1<>1))) then subq_1.c2 else subq_1.c2 end
         else case when (EXISTS (
            select  
                subq_1.c1 as c0, 
                subq_1.c0 as c1, 
                subq_1.c2 as c2, 
                ref_8.student_id2 as c3, 
                subq_1.c2 as c4, 
                subq_1.c0 as c5, 
                subq_1.c3 as c6, 
                (select student_id from students)
                   as c7, 
                subq_1.c4 as c8
              from 
                students as ref_8
              where ((1=1)) 
                or (cast(null as DOUBLE) ==
-- 996548869
 subq_1.c0))) 
          or ((subq_1.c1 LIKE
-- 900347851
 subq_1.c1) 
            and ((1<>1))) then subq_1.c2 else subq_1.c2 end
         end
      ), 

jennifer_2 AS (select  
    subq_2.c1 as c0, 
    subq_2.c5 as c1, 
    LEFT
-- 1654962007
(
      cast(subq_2.c1 as TEXT),
      cast(subq_2.c4 as DOUBLE)) as c2, 
    subq_2.c6 as c3
  from 
    (select  
          ref_9.student_id as c0, 
          ref_9.student_id2 as c1, 
          (select student_id from students)
             as c2, 
          ref_9.student_id2 as c3, 
          ref_9.student_id as c4, 
          ref_9.student_id2 as c5, 
          ref_9.student_id2 as c6
        from 
          students as ref_9
        where (((1=1)) 
            or (ref_9.student_id <
-- 222534640
 cast(null as DOUBLE))) 
          or ((ref_9.student_id <=
-- 1358072012
 ref_9.student_id) 
            and (ref_9.student_id ==
-- 996548869
 ref_9.student_id))) as subq_2
  where cast(nullif(cast(nullif(subq_2.c2,
        (select student_id from students)
          ) as DOUBLE),
      case when (subq_2.c0 <>
-- 1211649477
 subq_2.c4) 
          and ((((subq_2.c0 is NULL) 
                and (subq_2.c0 >=
-- 982200918
 subq_2.c0)) 
              or (subq_2.c3 LIKE
-- 1685662164
 subq_2.c2)) 
            and ((subq_2.c0 is not NULL) 
              and ((1<>1)))) then subq_2.c0 else subq_2.c0 end
        ) as DOUBLE) is NULL), 

jennifer_3 AS (select  
    (select student_id2 from students)
       as c0, 
    subq_3.c2 as c1
  from 
    (select  
          ref_12.student_id2 as c0, 
          (select student_id from students)
             as c1, 
          ref_10.student_id as c2, 
          ref_11.student_id2 as c3, 
          ref_12.student_id2 as c4, 
          ref_10.student_id2 as c5, 
          ref_13.student_id2 as c6, 
          ref_12.student_id2 as c7, 
          ref_11.student_id2 as c8, 
          case when (ref_13.student_id is NULL) 
              or (ref_13.student_id ==
-- 996548869
 ref_12.student_id) then ref_10.student_id2 else ref_10.student_id2 end
             as c9, 
          ref_12.student_id2 as c10, 
          (select student_id2 from students)
             as c11, 
          (select student_id2 from students)
             as c12
        from 
          students as ref_10
              left join students as ref_11
                left join students as ref_12
                on ((1=1))
              on ((1<>1))
            inner join students as ref_13
            on (ref_10.student_id2 LIKE
-- 900347851
 ref_10.student_id2)
        where (ref_10.student_id <=
-- 1358072012
 ref_13.student_id) 
          or (ref_13.student_id2 LIKE
-- 900347851
 ref_13.student_id2)) as subq_3
  where subq_3.c0 LIKE
-- 900347851
 subq_3.c7)
select  
    subq_4.c1 as c0
  from 
    (select  
          13 as c0, 
          55 as c1, 
          ref_15.student_id as c2
        from 
          jennifer_3 as ref_14
              left join students as ref_15
              on (ref_15.student_id is not NULL)
            inner join jennifer_1 as ref_16
              right join jennifer_2 as ref_17
                  inner join jennifer_0 as ref_18
                  on ((1=1))
                right join jennifer_2 as ref_19
                on ((ref_18.c0 =
-- 580422199
 ref_18.c0) 
                    or (ref_17.c3 is NULL))
              on (ref_19.c3 LIKE
-- 900347851
 ref_19.c0)
            on (ref_19.c0 LIKE
-- 1685662164
 ref_18.c0)
        where ref_19.c1 is not NULL) as subq_4
  where (1<>1)
