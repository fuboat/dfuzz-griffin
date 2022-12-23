WITH 
jennifer_0 AS (select  
    cast(coalesce(subq_0.c1,
      subq_0.c8) as DOUBLE) as c0
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          case when (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_0.student_id as c1, 
                    ref_0.student_id as c2, 
                    ref_0.student_id as c3, 
                    ref_0.student_id as c4, 
                    ref_1.student_id2 as c5, 
                    ref_0.student_id as c6, 
                    ref_1.student_id as c7
                  from 
                    students as ref_1
                  where ((1<>1)) 
                    or ((ref_1.student_id LIKE
-- 939597939
 ref_0.student_id) 
                      and (ref_1.student_id >
-- 737071478
 ref_0.student_id)))) 
              or (ref_0.student_id ==
-- 1149306577
 ref_0.student_id) then ref_0.student_id2 else ref_0.student_id2 end
             as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id as c8
        from 
          students as ref_0
        where ((ref_0.student_id >
-- 737071478
 (select student_id from students)
                ) 
            and (ref_0.student_id <>
-- 1562200406
 ref_0.student_id)) 
          or (ref_0.student_id <
-- 796529518
 ref_0.student_id)) as subq_0
  where (cast(coalesce(subq_0.c5,
        subq_0.c7) as TEXT) is NULL) 
    or (subq_0.c6 ==
-- 1149306577
 (select student_id from students)
        ))
select  
    REGEXP_SUBSTR
-- 1584327263
(
      cast(ref_2.student_id as DOUBLE),
      cast(ref_2.student_id2 as TEXT)) as c0, 
    ref_2.student_id2 as c1, 
    ref_2.student_id2 as c2, 
    ref_2.student_id as c3
  from 
    students as ref_2
  where (ref_2.student_id LIKE
-- 150568116
 case when EXISTS (
          select  
              ref_3.c0 as c0
            from 
              jennifer_0 as ref_3
            where (1=1)) then ref_2.student_id2 else ref_2.student_id2 end
        ) 
    or (ref_2.student_id =
-- 663087662
 ref_2.student_id)
