WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c2 as c1
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_0.student_id2 as c0
                  from 
                    students as ref_1
                  where ((ref_1.student_id LIKE
-- 1602182790
 ref_0.student_id2) 
                      or (((select student_id from students)
                             LIKE
-- 1602182790
 ref_1.student_id2) 
                        or ((ref_0.student_id MOD
-- 1135386147
 ref_1.student_id) 
                          and ((ref_1.student_id MOD
-- 1135386147
 ref_1.student_id) 
                            and ((1<>1)))))) 
                    and (EXISTS (
                      select  
                          ref_1.student_id as c0, 
                          ref_0.student_id2 as c1, 
                          (select student_id2 from students)
                             as c2, 
                          14 as c3
                        from 
                          students as ref_2
                        where ref_1.student_id LIKE
-- 1602182790
 ref_1.student_id2)))) 
              or (ref_0.student_id2 LIKE
-- 481387902
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
        where cast(null as DOUBLE) MOD
-- 1135386147
 ref_0.student_id) as subq_0
  where cast(coalesce(subq_0.c0,
      (select student_id from students)
        ) as DOUBLE) <>
-- 1460674641
 case when subq_0.c2 LIKE
-- 2124149955
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
      )
select  
    subq_1.c0 as c0, 
    case when subq_1.c6 >=
-- 861746410
 subq_1.c4 then subq_1.c4 else subq_1.c4 end
       as c1, 
    subq_1.c5 as c2
  from 
    (select  
          ref_3.student_id as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id as c3, 
          ref_3.student_id as c4, 
          ref_3.student_id as c5, 
          ref_3.student_id as c6
        from 
          students as ref_3
        where EXISTS (
          select  
              ref_3.student_id as c0, 
              ref_4.student_id as c1, 
              ref_3.student_id as c2, 
              ref_3.student_id2 as c3, 
              ref_3.student_id as c4, 
              ref_3.student_id as c5, 
              ref_3.student_id as c6, 
              ref_3.student_id2 as c7, 
              ref_3.student_id as c8, 
              ref_4.student_id as c9, 
              ref_4.student_id as c10, 
              ref_4.student_id2 as c11, 
              ref_4.student_id2 as c12, 
              59 as c13, 
              ref_3.student_id as c14, 
              ref_4.student_id as c15, 
              ref_4.student_id2 as c16, 
              ref_4.student_id as c17
            from 
              students as ref_4
            where ref_3.student_id2 is NULL)) as subq_1
  where (subq_1.c5 is NULL) 
    and ((EXISTS (
        select  
            subq_1.c0 as c0, 
            ref_7.c1 as c1, 
            ref_6.student_id2 as c2, 
            ref_7.c1 as c3, 
            ref_5.student_id as c4, 
            ref_7.c1 as c5, 
            ref_6.student_id as c6
          from 
            students as ref_5
                inner join students as ref_6
                on (ref_6.student_id is not NULL)
              inner join jennifer_0 as ref_7
              on (subq_1.c0 !=
-- 159037710
 ref_6.student_id)
          where ref_6.student_id MOD
-- 1135386147
 subq_1.c5)) 
      and ((select student_id from students)
           ==
-- 2063762111
 subq_1.c2))
