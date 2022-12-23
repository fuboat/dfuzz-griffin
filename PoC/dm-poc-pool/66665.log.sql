WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          case when ((ref_0.student_id2 LIKE
-- 1516266761
 ref_0.student_id2) 
                or (EXISTS (
                  select  
                      ref_1.student_id2 as c0, 
                      97 as c1, 
                      ref_1.student_id as c2
                    from 
                      students as ref_1
                    where ref_0.student_id2 LIKE
-- 847228023
 ref_0.student_id))) 
              and (((((1<>1)) 
                    or ((ref_0.student_id MOD
-- 1866000081
 ref_0.student_id) 
                      or (ref_0.student_id <=
-- 1900553541
 ref_0.student_id))) 
                  or ((select student_id from students)
                       <>
-- 400000569
 ref_0.student_id)) 
                and (((cast(null as DOUBLE) MOD
-- 1866000081
 ref_0.student_id) 
                    or (ref_0.student_id2 is not NULL)) 
                  and (ref_0.student_id LIKE
-- 1941690360
 ref_0.student_id))) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where ref_0.student_id <=
-- 1900553541
 ref_0.student_id) as subq_0
  where cast(nullif(case when subq_0.c0 !=
-- 733053144
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
        ,
      subq_0.c0) as DOUBLE) MOD
-- 1866000081
 subq_0.c0)
select  
    ref_2.c0 as c0, 
    ref_2.c0 as c1, 
    subq_1.c2 as c2, 
    ref_2.c0 as c3
  from 
    jennifer_0 as ref_2
      right join (select  
            (select student_id2 from students)
               as c0, 
            ref_3.c0 as c1, 
            (select student_id from students)
               as c2, 
            ref_3.c0 as c3, 
            ref_3.c0 as c4, 
            ref_3.c0 as c5, 
            ref_3.c0 as c6, 
            ref_3.c0 as c7, 
            ref_3.c0 as c8
          from 
            jennifer_0 as ref_3
          where (((EXISTS (
                  select  
                      ref_3.c0 as c0, 
                      ref_3.c0 as c1, 
                      ref_3.c0 as c2, 
                      ref_3.c0 as c3, 
                      ref_4.student_id as c4, 
                      ref_4.student_id2 as c5, 
                      ref_4.student_id as c6, 
                      ref_4.student_id as c7
                    from 
                      students as ref_4
                    where (select student_id from students)
                         >
-- 1780172261
 ref_4.student_id)) 
                or (cast(null as DOUBLE) =
-- 337453826
 cast(null as DOUBLE))) 
              or ((1<>1))) 
            or ((1=1))) as subq_1
      on ((subq_1.c2 LIKE
-- 410409117
 subq_1.c0) 
          or ((1=1)))
  where subq_1.c2 MOD
-- 1866000081
 cast(null as DOUBLE)
