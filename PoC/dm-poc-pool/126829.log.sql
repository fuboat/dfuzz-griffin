WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    case when subq_0.c2 LIKE
-- 370713210
 (select student_id2 from students)
           then subq_0.c2 else subq_0.c2 end
       as c1
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          82 as c1, 
          ref_1.student_id as c2
        from 
          students as ref_0
              inner join students as ref_1
              on (ref_0.student_id LIKE
-- 1809738985
 ref_0.student_id)
            left join students as ref_2
                inner join students as ref_3
                on ((1<>1))
              inner join students as ref_4
              on (ref_4.student_id <
-- 830053655
 ref_4.student_id)
            on (ref_1.student_id !=
-- 1870988342
 ref_3.student_id)
        where ref_0.student_id >
-- 1129656473
 ref_1.student_id) as subq_0
  where 88 is NULL), 

jennifer_1 AS (select  
    subq_1.c0 as c0
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_5.student_id2 as c0, 
                    ref_5.student_id as c1, 
                    ref_6.student_id as c2, 
                    ref_5.student_id2 as c3, 
                    ref_6.student_id as c4
                  from 
                    students as ref_6
                  where ((1=1)) 
                    or ((ref_6.student_id =
-- 1260047436
 (select student_id from students)
                          ) 
                      and ((ref_6.student_id <>
-- 774973107
 ref_6.student_id) 
                        and (ref_5.student_id2 LIKE
-- 2074518912
 ref_5.student_id))))) 
              and (ref_5.student_id =
-- 1260047436
 ref_5.student_id) then ref_5.student_id else ref_5.student_id end
             as c0
        from 
          students as ref_5
        where ref_5.student_id >
-- 1129656473
 ref_5.student_id) as subq_1
  where (subq_1.c0 MOD
-- 1916988100
 subq_1.c0) 
    or (EXISTS (
      select  
          ref_7.student_id2 as c0, 
          ref_8.student_id2 as c1, 
          subq_1.c0 as c2, 
          ref_7.student_id2 as c3, 
          ref_7.student_id2 as c4, 
          ref_7.student_id2 as c5, 
          ref_7.student_id2 as c6, 
          ref_8.student_id as c7, 
          subq_1.c0 as c8
        from 
          students as ref_7
            inner join students as ref_8
            on (subq_1.c0 >=
-- 23194568
 ref_7.student_id)
        where (select student_id from students)
             <
-- 830053655
 subq_1.c0))), 

jennifer_2 AS (select  
    subq_2.c4 as c0
  from 
    (select  
          ref_9.student_id as c0, 
          ref_9.student_id2 as c1, 
          ref_9.student_id as c2, 
          ref_9.student_id as c3, 
          ref_9.student_id as c4, 
          ref_9.student_id as c5, 
          ref_9.student_id as c6
        from 
          students as ref_9
        where (ref_9.student_id2 is not NULL) 
          or (ref_9.student_id2 is not NULL)) as subq_2
  where EXISTS (
    select  
        (select student_id2 from students)
           as c0, 
        subq_2.c1 as c1, 
        subq_2.c2 as c2, 
        subq_2.c1 as c3, 
        18 as c4, 
        ref_11.student_id as c5, 
        73 as c6, 
        subq_3.c4 as c7, 
        ref_11.student_id as c8, 
        subq_3.c2 as c9, 
        subq_2.c5 as c10, 
        subq_2.c4 as c11, 
        subq_3.c2 as c12, 
        subq_2.c5 as c13
      from 
        (select  
                ref_10.student_id as c0, 
                subq_2.c3 as c1, 
                ref_10.student_id2 as c2, 
                ref_10.student_id as c3, 
                subq_2.c0 as c4, 
                subq_2.c2 as c5, 
                (select student_id from students)
                   as c6
              from 
                students as ref_10
              where cast(null as DOUBLE) >=
-- 23194568
 subq_2.c2) as subq_3
          inner join students as ref_11
          on (subq_3.c6 MOD
-- 1916988100
 ref_11.student_id)
      where subq_3.c6 LIKE
-- 1809738985
 subq_2.c5))
select  
    ref_16.c0 as c0, 
    ref_16.c0 as c1
  from 
    (select  
            ref_12.student_id as c0, 
            ref_12.student_id2 as c1
          from 
            students as ref_12
                inner join students as ref_13
                on ((((1<>1)) 
                      or ((ref_12.student_id2 LIKE
-- 1914891902
 ref_12.student_id2) 
                        or (ref_13.student_id !=
-- 1870988342
 ref_13.student_id))) 
                    and (ref_13.student_id2 LIKE
-- 2074518912
 ref_13.student_id))
              inner join students as ref_14
              on (ref_14.student_id !=
-- 1870988342
 ref_13.student_id)
          where (select student_id from students)
               LIKE
-- 1809738985
 ref_12.student_id) as subq_4
      left join students as ref_15
        right join jennifer_1 as ref_16
        on ((1<>1))
      on (subq_4.c0 = ref_15.student_id )
  where ref_16.c0 <>
-- 774973107
 ref_15.student_id
