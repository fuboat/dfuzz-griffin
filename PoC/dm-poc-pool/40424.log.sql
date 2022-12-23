WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3
  from 
    (select  
          case when (ref_0.student_id <>
-- 1192077982
 ref_1.student_id) 
              or (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_3.student_id as c1, 
                    ref_1.student_id2 as c2, 
                    ref_0.student_id2 as c3, 
                    ref_2.student_id as c4, 
                    ref_2.student_id2 as c5, 
                    ref_5.student_id as c6, 
                    ref_0.student_id as c7, 
                    ref_0.student_id2 as c8, 
                    ref_0.student_id as c9
                  from 
                    students as ref_5
                  where ((ref_1.student_id LIKE
-- 1976731098
 ref_3.student_id2) 
                      and ((1<>1))) 
                    or (ref_0.student_id =
-- 1707142151
 ref_5.student_id))) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_0
              inner join students as ref_1
              on (ref_0.student_id is not NULL)
            right join students as ref_2
              right join students as ref_3
              on (EXISTS (
                  select  
                      ref_3.student_id as c0, 
                      ref_2.student_id as c1, 
                      (select student_id2 from students)
                         as c2, 
                      ref_4.student_id2 as c3, 
                      ref_3.student_id as c4
                    from 
                      students as ref_4
                    where (select student_id from students)
                         is not NULL))
            on (ref_3.student_id2 is not NULL)
        where (ref_3.student_id is NULL) 
          or (ref_2.student_id MOD
-- 1919609709
 ref_0.student_id)) as subq_0
  where EXISTS (
    select  
        subq_0.c1 as c0, 
        subq_0.c0 as c1, 
        subq_1.c1 as c2, 
        40 as c3, 
        subq_1.c0 as c4, 
        subq_1.c1 as c5, 
        subq_1.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_1.c0 as c10
      from 
        (select  
              ref_6.student_id2 as c0, 
              ref_6.student_id2 as c1
            from 
              students as ref_6
            where subq_0.c0 <
-- 89171812
 subq_0.c0) as subq_1
      where subq_0.c0 >
-- 428254694
 subq_0.c0))
select  
    ref_12.student_id as c0, 
    ref_10.student_id2 as c1
  from 
    students as ref_7
              right join students as ref_8
              on (ref_7.student_id LIKE
-- 1976731098
 ref_8.student_id2)
            inner join students as ref_9
              inner join students as ref_10
              on (ref_10.student_id >=
-- 1745496098
 ref_10.student_id)
            on (ref_7.student_id =
-- 1707142151
 ref_9.student_id)
          right join jennifer_0 as ref_11
          on (ref_11.c0 <=
-- 1311309537
 ref_7.student_id)
        inner join students as ref_12
          right join students as ref_13
            inner join students as ref_14
            on (((select student_id from students)
                     !=
-- 1938939786
 ref_13.student_id) 
                and (ref_14.student_id MOD
-- 1919609709
 ref_14.student_id))
          on ((EXISTS (
                select  
                    ref_13.student_id as c0, 
                    ref_13.student_id as c1, 
                    4 as c2, 
                    ref_14.student_id as c3, 
                    ref_14.student_id2 as c4, 
                    86 as c5, 
                    ref_13.student_id2 as c6
                  from 
                    students as ref_15
                  where ref_12.student_id is NULL)) 
              or ((ref_13.student_id >=
-- 1745496098
 ref_12.student_id) 
                or ((ref_13.student_id >
-- 428254694
 ref_12.student_id) 
                  or (ref_12.student_id is NULL))))
        on (ref_11.c0 <>
-- 1192077982
 ref_11.c0)
      left join jennifer_0 as ref_16
      on (ref_11.c3 MOD
-- 1919609709
 ref_14.student_id)
  where cast(null as DOUBLE) <>
-- 1192077982
 ref_11.c1
