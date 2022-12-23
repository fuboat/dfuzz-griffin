select  
  subq_2.c1 as c0, 
  subq_2.c0 as c1, 
  subq_2.c0 as c2, 
  subq_2.c0 as c3
from 
  (select  
          subq_0.c0 as c0, 
          nullif(subq_0.c0,
            (select student_id4 from students3)
              ) as c1, 
          subq_0.c0 as c2, 
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  subq_0.c0 as c1, 
                  ref_2.student_id as c2, 
                  ref_2.student_id2 as c3, 
                  ref_2.student_id3 as c4, 
                  subq_0.c0 as c5, 
                  subq_0.c0 as c6, 
                  subq_0.c0 as c7, 
                  subq_0.c0 as c8, 
                  subq_0.c0 as c9, 
                  ref_2.student_id3 as c10, 
                  ref_2.student_id2 as c11, 
                  (select student_id2 from students)
                     as c12
                from 
                  students as ref_2
                where ref_2.student_id is NULL) then (select student_id4 from students3)
               else (select student_id4 from students3)
               end
             as c3, 
          subq_0.c0 as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6
        from 
          (select  
                (select student_id from students)
                   as c0
              from 
                students as ref_0
              where (EXISTS (
                  select  
                      ref_0.student_id2 as c0, 
                      21 as c1, 
                      ref_1.student_id2 as c2
                    from 
                      students as ref_1
                    where ((1<>1)) 
                      or ((select ttt from students3)
                           XOR
-- 610321468
 null))) 
                or ((ref_0.student_id3 %
-- 172586429
 ref_0.student_id3) 
                  or (null <=
-- 1940799638
 (select xxxxxxxx from students3)
                      ))) as subq_0
        where subq_0.c0 XOR
-- 920603454
 (select ttt from students3)
            ) as subq_1
    right join (select  
          ref_3.student_id2 as c0, 
          ref_3.student_id3 as c1, 
          ref_3.student_id2 as c2
        from 
          students as ref_3
        where ref_3.student_id MOD
-- 1220066277
 ref_3.student_id2) as subq_2
    on (null *
-- 1514151414
 subq_2.c1)
where ((subq_1.c0 <=
-- 1894732264
 null) 
    and (null <=
-- 508979473
 (select ttt from students3)
        )) 
  or ((subq_1.c1 &
-- 841879679
 case when (null |
-- 1863929969
 (select xxxxxxxx from students3)
              ) 
          or (null ^
-- 571300068
 (select xxxxxxxx from students3)
              ) then ST_MultiPolygonFromText
-- 322168205
(
          case when (select ttt from students3)
                 <=
-- 1228190860
 null then null else null end
            ,
          subq_2.c1) else ST_MultiPolygonFromText
-- 322168205
(
          case when (select ttt from students3)
                 <=
-- 1228190860
 null then null else null end
            ,
          subq_2.c1) end
        ) 
    and (subq_1.c0 LIKE
-- 215231532
 null))