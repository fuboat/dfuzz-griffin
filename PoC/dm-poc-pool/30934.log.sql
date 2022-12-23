WITH 
jennifer_0 AS (select  
    cast(nullif(subq_0.c7,
      subq_0.c7) as INT) as c0, 
    subq_0.c6 as c1, 
    69 as c2, 
    subq_0.c4 as c3, 
    case when subq_0.c0 LIKE
-- 202055949
 subq_0.c4 then subq_0.c1 else subq_0.c1 end
       as c4, 
    subq_0.c7 as c5, 
    subq_0.c2 as c6
  from 
    (select  
          (select student_id from students)
             as c0, 
          (select student_id2 from students)
             as c1, 
          98 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7
        from 
          students as ref_0
        where ref_0.student_id <
-- 70402077
 ref_0.student_id3) as subq_0
  where subq_0.c3 MOD
-- 596510702
 subq_0.c1), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    (select student_id from students)
       as c4
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.xxxxxxxx as c0, 
                  ref_1.student_id2 as c1
                from 
                  students3 as ref_2
                where (((ref_1.student_id >
-- 1953038565
 ref_1.student_id2) 
                      or (ref_1.student_id3 <>
-- 1582463846
 ref_1.student_id)) 
                    or (95 MOD
-- 596510702
 ref_1.student_id3)) 
                  or (ref_2.xxxxxxxx LIKE
-- 633272919
 cast(null as TEXT))) then 80 else 80 end
             as c0
        from 
          students as ref_1
        where ref_1.student_id2 <
-- 70402077
 ref_1.student_id3) as subq_1
  where subq_1.c0 >
-- 1953038565
 cast(nullif(subq_1.c0,
      subq_1.c0) as INT))
select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    26 as c3, 
    subq_2.c0 as c4
  from 
    (select  
          ref_4.c4 as c0
        from 
          jennifer_0 as ref_3
            inner join jennifer_1 as ref_4
            on (ref_4.c4 is NULL)
        where ref_4.c2 is not NULL) as subq_2
  where subq_2.c0 <
-- 70402077
 subq_2.c0
