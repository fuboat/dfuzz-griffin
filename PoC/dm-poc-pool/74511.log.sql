WITH 
jennifer_0 AS (select  
    case when ref_0.student_id2 LIKE
-- 1242156461
 (select student_id from students)
           then ref_0.student_id else ref_0.student_id end
       as c0, 
    ref_0.student_id as c1, 
    ref_0.student_id2 as c2, 
    ref_0.student_id as c3, 
    ref_0.student_id2 as c4, 
    ref_0.student_id2 as c5
  from 
    students as ref_0
  where (1=1)), 

jennifer_1 AS (select  
    68 as c0, 
    subq_1.c0 as c1, 
    (select student_id from students)
       as c2, 
    subq_1.c0 as c3
  from 
    (select  
          case when ((select student_id from students)
                   ==
-- 2121234768
 subq_0.c2) 
              and (((subq_0.c2 =
-- 595827412
 subq_0.c2) 
                  or (EXISTS (
                    select  
                        subq_0.c2 as c0
                      from 
                        students as ref_2
                      where (EXISTS (
                          select  
                              ref_3.student_id as c0, 
                              subq_0.c0 as c1, 
                              ref_2.student_id2 as c2, 
                              subq_0.c2 as c3, 
                              ref_3.student_id2 as c4, 
                              subq_0.c1 as c5, 
                              subq_0.c4 as c6, 
                              subq_0.c2 as c7, 
                              (select student_id from students)
                                 as c8, 
                              ref_2.student_id2 as c9, 
                              subq_0.c2 as c10, 
                              ref_3.student_id as c11, 
                              (select student_id2 from students)
                                 as c12
                            from 
                              students as ref_3
                            where ref_3.student_id !=
-- 372504158
 ref_3.student_id)) 
                        and ((ref_2.student_id LIKE
-- 1987267562
 (select student_id from students)
                              ) 
                          or ((1=1)))))) 
                or ((subq_0.c2 LIKE
-- 1987267562
 subq_0.c2) 
                  and ((subq_0.c2 <>
-- 1897091332
 subq_0.c2) 
                    or (((select student_id from students)
                           MOD
-- 375861065
 subq_0.c2) 
                      or (subq_0.c2 ==
-- 2121234768
 subq_0.c2))))) then 28 else 28 end
             as c0
        from 
          (select  
                ref_1.student_id2 as c0, 
                (select student_id2 from students)
                   as c1, 
                ref_1.student_id as c2, 
                ref_1.student_id2 as c3, 
                ref_1.student_id2 as c4
              from 
                students as ref_1
              where cast(null as DOUBLE) <=
-- 378219289
 cast(null as DOUBLE)) as subq_0
        where subq_0.c4 LIKE
-- 695311102
 cast(null as TEXT)) as subq_1
  where cast(coalesce(NULLIF
-- 2050562779
(
        cast((select student_id from students)
           as DOUBLE),
        cast(case when EXISTS (
            select  
                ref_4.student_id as c0, 
                subq_1.c0 as c1, 
                subq_1.c0 as c2, 
                ref_4.student_id2 as c3, 
                ref_4.student_id as c4, 
                subq_1.c0 as c5, 
                ref_4.student_id as c6, 
                subq_1.c0 as c7, 
                ref_4.student_id as c8, 
                ref_4.student_id as c9
              from 
                students as ref_4
              where ref_4.student_id >=
-- 617436554
 ref_4.student_id) then cast(nullif((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE) else cast(nullif((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE) end
           as DOUBLE)),
      cast(null as DOUBLE)) as DOUBLE) <=
-- 378219289
 case when (1<>1) then (select student_id from students)
         else (select student_id from students)
         end
      )
select  
    ref_5.c1 as c0, 
    case when (1<>1) then ref_5.c3 else ref_5.c3 end
       as c1
  from 
    jennifer_1 as ref_5
  where EXISTS (
    select  
        ref_10.student_id as c0, 
        case when ref_10.student_id2 is not NULL then ref_5.c0 else ref_5.c0 end
           as c1, 
        50 as c2, 
        ref_7.student_id2 as c3
      from 
        jennifer_1 as ref_6
          inner join students as ref_7
            inner join jennifer_1 as ref_8
              inner join jennifer_0 as ref_9
                inner join students as ref_10
                on ((1<>1))
              on (ref_10.student_id is NULL)
            on (ref_9.c0 <=
-- 378219289
 (select student_id from students)
                  )
          on (ref_7.student_id is not NULL)
      where ref_9.c0 <
-- 1938088958
 ref_9.c0)
