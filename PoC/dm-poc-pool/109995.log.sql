WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    subq_0.c3 as c1, 
    subq_0.c3 as c2, 
    ref_0.student_id2 as c3, 
    (select student_id2 from students)
       as c4, 
    ref_0.student_id as c5, 
    subq_0.c7 as c6, 
    ref_0.student_id2 as c7, 
    subq_0.c9 as c8
  from 
    students as ref_0
      right join (select  
            ref_2.student_id as c0, 
            ref_2.student_id2 as c1, 
            ref_2.student_id as c2, 
            (select student_id from students)
               as c3, 
            ref_2.student_id2 as c4, 
            ref_2.student_id as c5, 
            ref_1.student_id2 as c6, 
            ref_2.student_id2 as c7, 
            ref_1.student_id as c8, 
            ref_2.student_id2 as c9
          from 
            students as ref_1
              inner join students as ref_2
              on (ref_1.student_id <
-- 891528784
 ref_1.student_id)
          where ref_2.student_id LIKE
-- 610645107
 ref_1.student_id2) as subq_0
      on (((ref_0.student_id is not NULL) 
            and (ref_0.student_id !=
-- 757950880
 subq_0.c8)) 
          and (subq_0.c3 MOD
-- 1405097218
 ref_0.student_id))
  where cast(coalesce(subq_0.c0,
      subq_0.c5) as DOUBLE) >
-- 976668784
 ref_0.student_id), 

jennifer_1 AS (select  
    subq_2.c3 as c0, 
    subq_2.c1 as c1, 
    cast(coalesce(subq_2.c1,
      cast(coalesce(subq_2.c1,
        subq_2.c2) as TEXT)) as TEXT) as c2
  from 
    (select  
          case when EXISTS (
              select  
                  ref_4.student_id as c0, 
                  (select student_id2 from students)
                     as c1, 
                  subq_1.c6 as c2, 
                  ref_4.student_id as c3, 
                  ref_4.student_id as c4, 
                  ref_4.student_id as c5, 
                  subq_1.c1 as c6, 
                  (select student_id2 from students)
                     as c7, 
                  66 as c8
                from 
                  students as ref_4
                where ref_4.student_id2 LIKE
-- 1255251761
 subq_1.c6) then subq_1.c4 else subq_1.c4 end
             as c0, 
          subq_1.c6 as c1, 
          subq_1.c6 as c2, 
          subq_1.c0 as c3
        from 
          (select  
                (select student_id from students)
                   as c0, 
                ref_3.student_id as c1, 
                81 as c2, 
                ref_3.student_id2 as c3, 
                ref_3.student_id as c4, 
                ref_3.student_id as c5, 
                ref_3.student_id2 as c6
              from 
                students as ref_3
              where (ref_3.student_id >
-- 976668784
 (select student_id from students)
                    ) 
                and (ref_3.student_id2 is not NULL)) as subq_1
        where subq_1.c0 is NULL) as subq_2
  where cast(null as DOUBLE) LIKE
-- 1827946632
 case when (select student_id from students)
           is not NULL then cast(nullif(subq_2.c0,
        subq_2.c3) as DOUBLE) else cast(nullif(subq_2.c0,
        subq_2.c3) as DOUBLE) end
      )
select  
    ref_5.c0 as c0, 
    ref_5.c1 as c1, 
    (select student_id2 from students)
       as c2, 
    ref_5.c2 as c3, 
    ref_5.c2 as c4
  from 
    jennifer_1 as ref_5
  where EXISTS (
    select  
        69 as c0, 
        ref_7.c0 as c1, 
        case when cast(null as DOUBLE) <>
-- 1026201114
 ref_8.c1 then ref_10.student_id2 else ref_10.student_id2 end
           as c2
      from 
        students as ref_6
              left join jennifer_1 as ref_7
              on ((1<>1))
            left join jennifer_0 as ref_8
            on (EXISTS (
                select  
                    ref_9.student_id2 as c0, 
                    ref_5.c0 as c1, 
                    ref_8.c0 as c2, 
                    ref_6.student_id as c3, 
                    ref_8.c4 as c4, 
                    ref_7.c0 as c5, 
                    (select student_id2 from students)
                       as c6, 
                    ref_6.student_id2 as c7, 
                    ref_5.c1 as c8, 
                    ref_5.c1 as c9, 
                    ref_9.student_id2 as c10
                  from 
                    students as ref_9
                  where ((ref_8.c5 <=
-- 2087770711
 (select student_id from students)
                          ) 
                      or (ref_7.c0 is not NULL)) 
                    or (ref_5.c2 is NULL)))
          left join students as ref_10
            inner join students as ref_11
            on ((1<>1))
          on (((1=1)) 
              and (ref_7.c0 <=
-- 2087770711
 ref_10.student_id))
      where cast(null as DOUBLE) <=
-- 2087770711
 (select student_id from students)
          )
