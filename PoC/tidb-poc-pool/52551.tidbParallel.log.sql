WITH 
jennifer_0 AS (select  
    ref_0.ttt as c0, 
    ref_0.ttt as c1, 
    ref_0.ttt as c2, 
    coalesce(ref_0.xxxxxxxx,
      null) as c3, 
    ref_0.xxxxxxxx as c4, 
    nullif(ref_0.student_id4,
      34) as c5, 
    87 as c6
  from 
    students3 as ref_0
  where ref_0.student_id4 <=
-- 367851507
 (select student_id from students)
      )
select  
    ref_2.student_id as c0, 
    case when null /
-- 1015532009
 (select ttt from students3)
           then ref_2.student_id else ref_2.student_id end
       as c1, 
    subq_0.c0 as c2
  from 
    (select  
            ref_1.student_id4 as c0, 
            ref_1.student_id4 as c1
          from 
            students3 as ref_1
          where (ref_1.student_id4 &
-- 837251408
 ref_1.ttt) 
            and (ref_1.student_id4 /
-- 2053532090
 ref_1.ttt)) as subq_0
      left join students as ref_2
      on (ref_2.student_id3 <=
-- 2011134716
 null)
  where VALUES
-- 1744974131
(
      subq_0.c1) >
-- 1793957324
 nullif((select ttt from students3)
        ,
      coalesce(case when null /
-- 1135304773
 ref_2.student_id2 then case when (subq_0.c0 is not NULL) 
              and ((select ttt from students3)
                   |
-- 410993461
 (select xxxxxxxx from students3)
                  ) then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when (subq_0.c0 is not NULL) 
              and ((select ttt from students3)
                   |
-- 410993461
 (select xxxxxxxx from students3)
                  ) then (select ttt from students3)
               else (select ttt from students3)
               end
             end
          ,
        JSON_EXTRACT
-- 1548312243
(
          null,
          null)))
