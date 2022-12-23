WITH 
jennifer_0 AS (select  
    45 as c0, 
    subq_0.c11 as c1, 
    subq_0.c9 as c2, 
    ISDATE
-- 1965421244
(
      cast((select student_id2 from students)
         as TEXT)) as c3, 
    case when (1<>1) then case when (subq_0.c11 <>
-- 400000569
 subq_0.c3) 
          or (subq_0.c10 is not NULL) then 25 else 25 end
         else case when (subq_0.c11 <>
-- 400000569
 subq_0.c3) 
          or (subq_0.c10 is not NULL) then 25 else 25 end
         end
       as c4, 
    subq_0.c6 as c5, 
    subq_0.c10 as c6, 
    (select student_id from students)
       as c7, 
    subq_0.c3 as c8, 
    subq_0.c3 as c9
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6, 
          (select student_id2 from students)
             as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id2 as c10, 
          case when (EXISTS (
                select  
                    48 as c0, 
                    ref_0.student_id as c1, 
                    ref_0.student_id as c2, 
                    ref_1.student_id2 as c3
                  from 
                    students as ref_1
                  where (ref_1.student_id <=
-- 1900553541
 ref_1.student_id) 
                    and ((ref_1.student_id2 is not NULL) 
                      or (((ref_0.student_id !=
-- 733053144
 ref_0.student_id) 
                          and (ref_0.student_id LIKE
-- 1941690360
 cast(null as DOUBLE))) 
                        or (ref_0.student_id =
-- 337453826
 ref_0.student_id))))) 
              and (ref_0.student_id ==
-- 1081174232
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c11, 
          ref_0.student_id2 as c12
        from 
          students as ref_0
        where ref_0.student_id >
-- 1780172261
 ref_0.student_id) as subq_0
  where (subq_0.c11 ==
-- 1081174232
 subq_0.c1) 
    and (EXISTS (
      select  
          ref_2.student_id2 as c0, 
          subq_0.c9 as c1
        from 
          students as ref_2
        where subq_0.c3 ==
-- 1081174232
 subq_0.c11)))
select  
    subq_1.c1 as c0, 
    (select student_id from students)
       as c1, 
    subq_1.c4 as c2, 
    case when subq_1.c1 LIKE
-- 1516266761
 subq_1.c1 then subq_1.c2 else subq_1.c2 end
       as c3
  from 
    (select  
          ref_3.student_id as c0, 
          ref_3.student_id2 as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id as c3, 
          ref_3.student_id as c4, 
          ref_3.student_id as c5, 
          ref_3.student_id as c6
        from 
          students as ref_3
        where ((ref_3.student_id ==
-- 1081174232
 ref_3.student_id) 
            or ((ref_3.student_id !=
-- 733053144
 ref_3.student_id) 
              or ((1<>1)))) 
          and (((ref_3.student_id <=
-- 1900553541
 ref_3.student_id) 
              and (EXISTS (
                select  
                    ref_4.c6 as c0
                  from 
                    jennifer_0 as ref_4
                  where (1<>1)))) 
            or (cast(null as DOUBLE) =
-- 337453826
 ref_3.student_id))) as subq_1
  where subq_1.c2 <=
-- 1900553541
 subq_1.c5
