WITH 
jennifer_0 AS (select  
    7 as c0, 
    subq_0.c1 as c1, 
    FIELD
-- 1355136414
(
      cast(cast(null as DOUBLE) as DOUBLE),
      cast((select student_id2 from students)
         as TEXT)) as c2, 
    subq_0.c1 as c3, 
    subq_0.c0 as c4
  from 
    (select  
          20 as c0, 
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_4.student_id as c1, 
                  ref_2.student_id2 as c2, 
                  ref_5.student_id as c3, 
                  ref_4.student_id as c4, 
                  ref_0.student_id as c5, 
                  ref_5.student_id2 as c6, 
                  ref_4.student_id2 as c7, 
                  ref_2.student_id as c8, 
                  ref_5.student_id as c9, 
                  ref_5.student_id2 as c10, 
                  ref_4.student_id as c11, 
                  ref_0.student_id2 as c12, 
                  ref_2.student_id as c13, 
                  ref_4.student_id as c14, 
                  ref_5.student_id2 as c15, 
                  ref_4.student_id2 as c16, 
                  ref_4.student_id2 as c17, 
                  ref_4.student_id as c18, 
                  ref_5.student_id as c19
                from 
                  students as ref_5
                where (((ref_5.student_id2 LIKE
-- 109672009
 ref_3.student_id2) 
                      and (ref_1.student_id2 LIKE
-- 1671196046
 ref_4.student_id)) 
                    and (ref_3.student_id is not NULL)) 
                  and (ref_4.student_id >=
-- 483911450
 ref_2.student_id)) then ref_1.student_id else ref_1.student_id end
             as c1
        from 
          students as ref_0
              inner join students as ref_1
                inner join students as ref_2
                on (((ref_2.student_id2 LIKE
-- 109672009
 ref_2.student_id2) 
                      and ((ref_2.student_id <
-- 932163249
 ref_2.student_id) 
                        or (ref_2.student_id MOD
-- 1960840507
 ref_2.student_id))) 
                    or (ref_1.student_id2 is not NULL))
              on ((1=1))
            inner join students as ref_3
              inner join students as ref_4
              on (ref_4.student_id <>
-- 998437372
 ref_4.student_id)
            on (cast(null as DOUBLE) <>
-- 998437372
 ref_1.student_id)
        where ((EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_0.student_id2 as c1, 
                  ref_4.student_id2 as c2
                from 
                  students as ref_6
                where ref_3.student_id <=
-- 1981451587
 ref_2.student_id)) 
            and (ref_4.student_id ==
-- 1892349609
 ref_0.student_id)) 
          and (ref_2.student_id LIKE
-- 1090778224
 ref_0.student_id)) as subq_0
  where (subq_0.c1 LIKE
-- 248573965
 cast(null as TEXT)) 
    and (case when subq_0.c1 <>
-- 998437372
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
         >=
-- 483911450
 subq_0.c1)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    (select student_id from students)
       as c1, 
    subq_2.c1 as c2
  from 
    (select  
            ref_7.student_id as c0, 
            ref_7.student_id as c1, 
            59 as c2, 
            ref_7.student_id2 as c3, 
            ref_7.student_id as c4, 
            ref_7.student_id as c5, 
            ref_7.student_id as c6
          from 
            students as ref_7
          where ref_7.student_id2 LIKE
-- 1671196046
 ref_7.student_id) as subq_1
      inner join (select  
            ref_8.student_id as c0, 
            ref_8.student_id as c1
          from 
            students as ref_8
          where ref_8.student_id2 is not NULL) as subq_2
      on (subq_1.c1 !=
-- 2015300301
 subq_1.c5)
  where cast(coalesce(subq_1.c1,
      subq_1.c6) as DOUBLE) LIKE
-- 248573965
 subq_1.c3), 

jennifer_2 AS (select  
    subq_3.c0 as c0, 
    case when 97 is not NULL then LTRIM
-- 1573775188
(
        cast(subq_3.c3 as DOUBLE),
        cast(subq_3.c2 as TEXT)) else LTRIM
-- 1573775188
(
        cast(subq_3.c3 as DOUBLE),
        cast(subq_3.c2 as TEXT)) end
       as c1
  from 
    (select  
            ref_9.student_id as c0, 
            ref_9.student_id as c1, 
            ref_9.student_id2 as c2, 
            ref_9.student_id as c3
          from 
            students as ref_9
          where ref_9.student_id LIKE
-- 1090778224
 ref_9.student_id) as subq_3
      right join students as ref_10
      on (ref_10.student_id =
-- 1531673052
 subq_3.c3)
  where subq_3.c1 MOD
-- 1960840507
 subq_3.c3)
select  
    subq_4.c4 as c0, 
    subq_4.c3 as c1, 
    subq_4.c5 as c2, 
    LTRIM
-- 1573775188
(
      cast(subq_4.c1 as DOUBLE),
      cast(case when subq_4.c2 LIKE
-- 109672009
 subq_4.c2 then (select student_id2 from students)
           else (select student_id2 from students)
           end
         as TEXT)) as c3, 
    subq_4.c2 as c4, 
    subq_4.c3 as c5
  from 
    (select  
          ref_11.c0 as c0, 
          ref_12.c0 as c1, 
          ref_15.student_id2 as c2, 
          ref_13.c1 as c3, 
          ref_11.c3 as c4, 
          ref_13.c4 as c5
        from 
          jennifer_0 as ref_11
              left join jennifer_2 as ref_12
                  inner join jennifer_0 as ref_13
                  on ((select student_id2 from students)
                         LIKE
-- 109672009
 (select student_id2 from students)
                        )
                left join jennifer_2 as ref_14
                on (ref_13.c1 = ref_14.c0 )
              on (ref_12.c0 is not NULL)
            inner join students as ref_15
            on (cast(null as DOUBLE) LIKE
-- 248573965
 (select student_id2 from students)
                  )
        where ref_15.student_id2 is not NULL) as subq_4
  where subq_4.c2 LIKE
-- 1671196046
 subq_4.c3
