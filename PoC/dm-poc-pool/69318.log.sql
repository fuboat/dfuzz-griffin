WITH 
jennifer_0 AS (select  
    subq_0.c7 as c0, 
    subq_0.c6 as c1, 
    subq_0.c5 as c2, 
    case when (subq_0.c0 MOD
-- 311764550
 subq_0.c5) 
        and (subq_0.c3 LIKE
-- 840326807
 subq_0.c5) then subq_0.c6 else subq_0.c6 end
       as c3, 
    subq_0.c4 as c4, 
    subq_0.c4 as c5
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          (select student_id2 from students)
             as c3, 
          ref_0.student_id2 as c4, 
          case when (((select student_id from students)
                     LIKE
-- 438459072
 ref_0.student_id) 
                or ((ref_0.student_id2 LIKE
-- 1066167740
 (select student_id2 from students)
                      ) 
                  or (EXISTS (
                    select  
                        (select student_id from students)
                           as c0
                      from 
                        students as ref_1
                      where (EXISTS (
                          select  
                              ref_0.student_id2 as c0
                            from 
                              students as ref_2
                            where ref_1.student_id LIKE
-- 437171682
 ref_2.student_id2)) 
                        and (ref_1.student_id >=
-- 791045024
 ref_0.student_id))))) 
              or (ref_0.student_id2 LIKE
-- 1066167740
 ref_0.student_id2) then ref_0.student_id else ref_0.student_id end
             as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7
        from 
          students as ref_0
        where (EXISTS (
            select  
                ref_3.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_3.student_id2 as c2, 
                ref_3.student_id2 as c3, 
                ref_3.student_id as c4, 
                ref_3.student_id as c5, 
                ref_3.student_id as c6, 
                (select student_id from students)
                   as c7
              from 
                students as ref_3
              where (1=1))) 
          or (ref_0.student_id ==
-- 320738553
 ref_0.student_id)) as subq_0
  where case when ((subq_0.c5 >=
-- 791045024
 cast(null as DOUBLE)) 
          or (subq_0.c7 LIKE
-- 840326807
 subq_0.c0)) 
        and (subq_0.c5 LIKE
-- 437171682
 (select student_id2 from students)
            ) then (select student_id2 from students)
         else (select student_id2 from students)
         end
       LIKE
-- 1066167740
 subq_0.c1)
select  
    ref_4.c0 as c0, 
    ref_4.c1 as c1, 
    ref_4.c2 as c2
  from 
    jennifer_0 as ref_4
  where (ref_4.c2 MOD
-- 311764550
 ref_4.c2) 
    or ((case when ((1=1)) 
            or (cast(null as DOUBLE) =
-- 475053424
 ref_4.c2) then ref_4.c4 else ref_4.c4 end
           is not NULL) 
      and ((ref_4.c2 !=
-- 918126031
 ref_4.c2) 
        and (((((ref_4.c2 <=
-- 1621602376
 ref_4.c2) 
                and (ref_4.c2 MOD
-- 311764550
 ref_4.c2)) 
              and ((ref_4.c5 is not NULL) 
                and (((cast(null as DOUBLE) >
-- 2055082152
 (select student_id from students)
                        ) 
                    and (ref_4.c2 LIKE
-- 437171682
 ref_4.c1)) 
                  or (ref_4.c2 LIKE
-- 438459072
 ref_4.c2)))) 
            or ((((ref_4.c2 LIKE
-- 438459072
 ref_4.c2) 
                  and ((ref_4.c2 >
-- 2055082152
 ref_4.c2) 
                    or ((ref_4.c2 >
-- 2055082152
 ref_4.c2) 
                      and (ref_4.c1 LIKE
-- 1066167740
 ref_4.c4)))) 
                or (((1<>1)) 
                  or (((ref_4.c2 >
-- 2055082152
 ref_4.c2) 
                      or (EXISTS (
                        select  
                            ref_4.c3 as c0
                          from 
                            jennifer_0 as ref_5
                          where cast(null as TEXT) LIKE
-- 1066167740
 cast(null as TEXT)))) 
                    and (ref_4.c2 ==
-- 320738553
 ref_4.c2)))) 
              or (ref_4.c2 LIKE
-- 437171682
 ref_4.c1))) 
          or ((ref_4.c2 !=
-- 918126031
 ref_4.c2) 
            and (ref_4.c2 >=
-- 791045024
 (select student_id from students)
                )))))
