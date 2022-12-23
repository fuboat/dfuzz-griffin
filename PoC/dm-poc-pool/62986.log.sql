select  
  subq_2.c1 as c0, 
  ref_10.student_id as c1, 
  cast(nullif(subq_0.c0,
    subq_1.c7) as DOUBLE) as c2, 
  UNHEX
-- 1116300579
(
    cast(ref_11.student_id2 as TEXT)) as c3, 
  subq_0.c0 as c4, 
  ref_6.student_id as c5, 
  subq_1.c0 as c6, 
  (select student_id2 from students)
     as c7, 
  subq_0.c0 as c8, 
  ref_4.student_id2 as c9, 
  subq_1.c0 as c10, 
  ref_4.student_id as c11
from 
  (select  
          ref_0.student_id as c0
        from 
          students as ref_0
        where (EXISTS (
            select  
                ref_0.student_id2 as c0, 
                (select student_id2 from students)
                   as c1
              from 
                students as ref_1
              where (1<>1))) 
          or (((ref_0.student_id =
-- 1932649716
 ref_0.student_id) 
              or (EXISTS (
                select  
                    ref_2.student_id2 as c0, 
                    ref_2.student_id as c1, 
                    ref_0.student_id as c2
                  from 
                    students as ref_2
                  where ref_0.student_id2 is not NULL))) 
            or (ref_0.student_id MOD
-- 353350916
 ref_0.student_id))) as subq_0
    left join students as ref_3
            inner join students as ref_4
            on ((ref_4.student_id ==
-- 606189876
 ref_4.student_id) 
                or ((select student_id from students)
                     LIKE
-- 1622595011
 ref_4.student_id))
          inner join students as ref_5
            left join students as ref_6
            on (ref_5.student_id LIKE
-- 1622595011
 ref_6.student_id)
          on (ref_4.student_id2 LIKE
-- 529508606
 ref_4.student_id2)
        inner join (select  
                ref_7.student_id as c0, 
                ref_7.student_id as c1, 
                ref_7.student_id2 as c2, 
                ref_7.student_id as c3, 
                ref_7.student_id as c4, 
                ref_7.student_id2 as c5, 
                ref_7.student_id2 as c6, 
                ref_7.student_id as c7
              from 
                students as ref_7
              where ((ref_7.student_id2 LIKE
-- 529508606
 cast(null as TEXT)) 
                  and ((ref_7.student_id =
-- 1932649716
 ref_7.student_id) 
                    and ((1=1)))) 
                or ((1<>1))) as subq_1
          left join students as ref_8
          on (subq_1.c0 LIKE
-- 1622595011
 subq_1.c1)
        on (ref_4.student_id is NULL)
      inner join (select  
                ref_9.student_id2 as c0, 
                ref_9.student_id as c1, 
                ref_9.student_id2 as c2, 
                ref_9.student_id as c3, 
                ref_9.student_id as c4, 
                ref_9.student_id2 as c5, 
                ref_9.student_id as c6, 
                ref_9.student_id2 as c7, 
                ref_9.student_id2 as c8, 
                ref_9.student_id2 as c9, 
                ref_9.student_id2 as c10, 
                35 as c11
              from 
                students as ref_9
              where (ref_9.student_id >=
-- 2023159745
 ref_9.student_id) 
                and (ref_9.student_id is not NULL)) as subq_2
          inner join students as ref_10
            inner join students as ref_11
            on (ref_10.student_id <=
-- 1835913922
 ref_10.student_id)
          on (((EXISTS (
                  select  
                      ref_12.student_id2 as c0
                    from 
                      students as ref_12
                    where ref_12.student_id2 is NULL)) 
                and ((subq_2.c1 ==
-- 606189876
 ref_11.student_id) 
                  and (((1<>1)) 
                    or ((1<>1))))) 
              or ((((1<>1)) 
                  or (((select student_id from students)
                         is not NULL) 
                    and (EXISTS (
                      select  
                          subq_2.c3 as c0
                        from 
                          students as ref_13
                        where (((((EXISTS (
                                    select  
                                        ref_11.student_id as c0, 
                                        ref_10.student_id2 as c1
                                      from 
                                        students as ref_14
                                      where ref_14.student_id >=
-- 2023159745
 ref_13.student_id)) 
                                  or ((subq_2.c6 LIKE
-- 1967787158
 ref_10.student_id2) 
                                    and ((1=1)))) 
                                and ((1<>1))) 
                              or (subq_2.c6 MOD
-- 353350916
 ref_11.student_id)) 
                            or ((1<>1))) 
                          and (subq_2.c1 =
-- 1932649716
 subq_2.c4))))) 
                or (ref_10.student_id is not NULL)))
        inner join students as ref_15
        on (subq_2.c5 LIKE
-- 529508606
 ref_10.student_id2)
      on (EXISTS (
          select  
              subq_2.c3 as c0, 
              ref_17.student_id2 as c1, 
              ref_11.student_id as c2
            from 
              students as ref_16
                inner join students as ref_17
                on (ref_11.student_id is not NULL)
            where (1<>1)))
    on (ref_5.student_id2 is NULL)
where (((select student_id from students)
         is not NULL) 
    or ((select student_id from students)
         is NULL)) 
  or (ref_3.student_id is not NULL)