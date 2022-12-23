WITH 
jennifer_0 AS (select  
    SOUNDEX
-- 782351021
(
      cast((select student_id from students)
         as DOUBLE)) as c0, 
    subq_0.c5 as c1, 
    UNIX_TIMESTAMP
-- 1374391529
(
      cast(subq_0.c5 as TEXT)) as c2
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          ref_0.student_id as c1, 
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_0.student_id2 as c1, 
                  ref_2.student_id as c2, 
                  ref_2.student_id2 as c3, 
                  ref_3.student_id as c4, 
                  ref_1.student_id as c5, 
                  ref_1.student_id2 as c6, 
                  ref_2.student_id2 as c7
                from 
                  students as ref_4
                where EXISTS (
                  select  
                      ref_4.student_id2 as c0, 
                      ref_3.student_id2 as c1, 
                      ref_4.student_id2 as c2, 
                      ref_4.student_id2 as c3, 
                      ref_3.student_id2 as c4, 
                      ref_2.student_id as c5, 
                      ref_1.student_id2 as c6, 
                      ref_1.student_id as c7, 
                      ref_0.student_id2 as c8, 
                      ref_3.student_id as c9, 
                      ref_0.student_id2 as c10
                    from 
                      students as ref_5
                    where ((ref_1.student_id2 is not NULL) 
                        and (((ref_1.student_id >=
-- 483911450
 ref_0.student_id) 
                            and ((1=1))) 
                          and (ref_2.student_id =
-- 1531673052
 ref_4.student_id))) 
                      and (ref_3.student_id2 LIKE
-- 1671196046
 ref_0.student_id))) then ref_3.student_id else ref_3.student_id end
             as c2, 
          ref_0.student_id as c3, 
          ref_2.student_id as c4, 
          ref_1.student_id2 as c5
        from 
          students as ref_0
              left join students as ref_1
                inner join students as ref_2
                on ((1=1))
              on (ref_2.student_id <>
-- 998437372
 cast(null as DOUBLE))
            right join students as ref_3
            on ((1<>1))
        where (ref_3.student_id <=
-- 1981451587
 ref_3.student_id) 
          or (ref_0.student_id <
-- 932163249
 ref_2.student_id)) as subq_0
  where subq_0.c2 MOD
-- 1960840507
 subq_0.c2), 

jennifer_1 AS (select  
    ref_6.student_id as c0, 
    ref_7.student_id as c1, 
    ref_6.student_id as c2
  from 
    students as ref_6
      right join students as ref_7
      on (EXISTS (
          select  
              ref_7.student_id as c0, 
              ref_8.student_id2 as c1
            from 
              students as ref_8
            where (1<>1)))
  where ((1=1)) 
    and (case when ref_7.student_id >
-- 250374036
 ref_6.student_id then ref_7.student_id else ref_7.student_id end
         >=
-- 483911450
 REGEXP_SUBSTR
-- 1511153954
(
        cast(ref_6.student_id2 as TEXT),
        cast((select student_id from students)
           as DOUBLE))))
select  
    ref_9.c2 as c0, 
    ref_9.c0 as c1, 
    ref_9.c1 as c2, 
    ref_9.c0 as c3, 
    (select student_id from students)
       as c4, 
    LCASE
-- 1695348756
(
      cast(ref_9.c1 as TEXT)) as c5, 
    ref_9.c0 as c6, 
    ref_9.c1 as c7, 
    cast(nullif(ref_9.c0,
      ref_9.c2) as DOUBLE) as c8, 
    59 as c9, 
    ref_9.c2 as c10, 
    ref_9.c2 as c11, 
    (select student_id2 from students)
       as c12
  from 
    jennifer_0 as ref_9
  where (EXISTS (
      select  
          18 as c0, 
          ref_10.c2 as c1, 
          ref_9.c2 as c2
        from 
          jennifer_0 as ref_10
        where (ref_9.c0 !=
-- 2015300301
 ref_9.c0) 
          or (ref_10.c0 !=
-- 2015300301
 ref_10.c2))) 
    and (ref_9.c2 =
-- 1531673052
 ref_9.c0)
