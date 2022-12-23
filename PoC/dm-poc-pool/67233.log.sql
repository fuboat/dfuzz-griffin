WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1, 
    (select student_id2 from students)
       as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    subq_0.c0 as c5
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_0.student_id as c1
                  from 
                    students as ref_1
                  where EXISTS (
                    select  
                        ref_2.student_id2 as c0
                      from 
                        students as ref_2
                      where ref_2.student_id2 LIKE
-- 1727516294
 ref_2.student_id))) 
              or (ref_0.student_id LIKE
-- 911317112
 ref_0.student_id2) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where ref_0.student_id LIKE
-- 1424018007
 ref_0.student_id) as subq_0
  where (subq_0.c0 >
-- 587131384
 subq_0.c0) 
    and ((subq_0.c0 MOD
-- 329888963
 subq_0.c0) 
      or ((1<>1)))), 

jennifer_1 AS (select  
    subq_2.c2 as c0
  from 
    (select  
            ref_3.student_id as c0, 
            ref_3.student_id2 as c1, 
            ref_3.student_id2 as c2, 
            26 as c3
          from 
            students as ref_3
          where ref_3.student_id2 LIKE
-- 1727516294
 ref_3.student_id) as subq_1
      inner join (select  
            ref_4.student_id2 as c0, 
            ref_4.student_id2 as c1, 
            ref_4.student_id2 as c2, 
            ref_4.student_id as c3
          from 
            students as ref_4
          where ref_4.student_id LIKE
-- 911317112
 ref_4.student_id2) as subq_2
      on (subq_2.c0 is not NULL)
  where subq_1.c2 is not NULL)
select  
    subq_3.c3 as c0
  from 
    (select  
          ref_5.c0 as c0, 
          ref_5.c0 as c1, 
          case when EXISTS (
              select  
                  ref_6.c3 as c0, 
                  (select student_id2 from students)
                     as c1, 
                  ref_5.c0 as c2, 
                  2 as c3, 
                  (select student_id2 from students)
                     as c4, 
                  ref_5.c0 as c5
                from 
                  jennifer_0 as ref_6
                where cast(null as DOUBLE) =
-- 1818573068
 ref_6.c5) then ref_5.c0 else ref_5.c0 end
             as c2, 
          ref_5.c0 as c3, 
          ref_5.c0 as c4, 
          ref_5.c0 as c5
        from 
          jennifer_1 as ref_5
        where (cast(null as DOUBLE) >=
-- 285024698
 cast(null as DOUBLE)) 
          and (ref_5.c0 is not NULL)) as subq_3
  where (ISDATE
-- 1922353738
(
        cast((select student_id from students)
           as DOUBLE)) >=
-- 285024698
 LPAD
-- 2033095725
(
        cast(subq_3.c5 as TEXT),
        cast(case when (select student_id from students)
               <=
-- 336991416
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           as DOUBLE))) 
    or ((1=1))
