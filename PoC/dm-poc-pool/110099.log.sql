WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2, 
    cast(coalesce(subq_0.c2,
      case when subq_0.c0 !=
-- 2067527535
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
        ) as INT) as c3, 
    subq_0.c0 as c4, 
    subq_0.c1 as c5, 
    subq_0.c1 as c6
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_1.xxxxxxxx as c0
                from 
                  students3 as ref_1
                where (select student_id from students)
                     LIKE
-- 1378516021
 ref_1.xxxxxxxx) then (select student_id from students)
               else (select student_id from students)
               end
             as c1, 
          ref_0.student_id3 as c2
        from 
          students as ref_0
        where ref_0.student_id is not NULL) as subq_0
  where subq_0.c2 ==
-- 1868396261
 cast(coalesce((select student_id from students)
        ,
      subq_0.c1) as INT))
select  
    cast(coalesce(ref_3.student_id2,
      ref_3.student_id2) as INT) as c0, 
    subq_1.c2 as c1, 
    ref_3.student_id2 as c2, 
    subq_1.c0 as c3
  from 
    (select  
            (select student_id2 from students)
               as c0, 
            ref_2.xxxxxxxx as c1, 
            ref_2.xxxxxxxx as c2, 
            (select xxxxxxxx from students3)
               as c3
          from 
            students3 as ref_2
          where ref_2.xxxxxxxx is NULL) as subq_1
      inner join students as ref_3
      on (ref_3.student_id2 LIKE
-- 1378516021
 subq_1.c2)
  where EXISTS (
    select  
        ref_4.c4 as c0, 
        ref_3.student_id as c1, 
        89 as c2, 
        DIFFERENCE
-- 1134433230
(
          cast(subq_1.c1 as TEXT),
          cast(subq_1.c2 as TEXT)) as c3, 
        subq_1.c1 as c4, 
        ref_4.c1 as c5
      from 
        jennifer_0 as ref_4
      where ref_4.c0 !=
-- 2067527535
 ref_4.c1)
