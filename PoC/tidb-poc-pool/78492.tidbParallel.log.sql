select  
  ref_2.student_id2 as c0, 
  ref_7.xxxxxxxx as c1, 
  ref_5.student_id as c2, 
  ref_1.student_id3 as c3, 
  coalesce(ref_2.student_id,
    ref_2.student_id3) as c4, 
  ref_5.student_id as c5, 
  case when (ref_3.student_id ||
-- 1247655423
 ref_1.student_id2) 
      and (ref_2.student_id is not NULL) then ref_1.student_id else ref_1.student_id end
     as c6, 
  ref_3.student_id as c7, 
  ref_0.student_id as c8, 
  ref_6.student_id2 as c9, 
  ref_1.student_id2 as c10
from 
  students as ref_0
        inner join students as ref_1
            left join students as ref_2
            on ((select ttt from students3)
                   ||
-- 292594697
 null)
          left join students as ref_3
          on ((select ttt from students3)
                 AND
-- 307294213
 (select xxxxxxxx from students3)
                )
        on (EXISTS (
            select  
                ref_3.student_id3 as c0
              from 
                students as ref_4
              where (((1<>1)) 
                  and (ref_4.student_id3 is not NULL)) 
                and ((null >
-- 1228015056
 ref_2.student_id2) 
                  or (null ^
-- 1044574246
 null))))
      left join students as ref_5
      on ((((select xxxxxxxx from students3)
                 =
-- 336351825
 (select ttt from students3)
                ) 
            or ((ref_2.student_id3 ||
-- 189577091
 (select xxxxxxxx from students3)
                  ) 
              and (((select ttt from students3)
                     >=
-- 734673185
 ref_2.student_id3) 
                or (ref_1.student_id is not NULL)))) 
          or (((((1=1)) 
                or (null <=
-- 976112927
 (select ttt from students3)
                    )) 
              and (ref_0.student_id >
-- 1887097654
 (select xxxxxxxx from students3)
                  )) 
            or (null ^
-- 1148917313
 ref_5.student_id2)))
    inner join students as ref_6
      left join students3 as ref_7
      on (ref_7.xxxxxxxx >
-- 1412609598
 ref_7.student_id4)
    on ((((1<>1)) 
          and (ref_7.xxxxxxxx <>
-- 2140735740
 ref_7.ttt)) 
        or (100 <
-- 445810436
 null))
where ref_7.xxxxxxxx >=
-- 1343300599
 VALUES
-- 1238386917
(
    ref_5.student_id3)