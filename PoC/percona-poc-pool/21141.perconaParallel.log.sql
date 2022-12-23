select  
  ref_2.student_id as c0
from 
  (select  
          (select student_id from students)
             as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3, 
          case when (select ttt from students3)
                 MOD
-- 1436134600
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
             as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6, 
          subq_0.c0 as c7, 
          subq_0.c0 as c8, 
          case when EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_1.ttt as c1, 
                  subq_0.c0 as c2, 
                  51 as c3
                from 
                  students3 as ref_1
                where ref_1.ttt =
-- 1845782132
 subq_0.c0) then 60 else 60 end
             as c9, 
          subq_0.c0 as c10, 
          (select student_id2 from students)
             as c11
        from 
          (select  
                (select student_id4 from students3)
                   as c0
              from 
                students3 as ref_0
              where (1=1)) as subq_0
        where (select xxxxxxxx from students3)
             <
-- 45765684
 null) as subq_1
    right join students as ref_2
        left join students as ref_3
        on ((null |
-- 986825536
 null) 
            or (((EXISTS (
                  select  
                      ref_4.xxxxxxxx as c0, 
                      ref_2.student_id3 as c1, 
                      (select ttt from students3)
                         as c2, 
                      ref_2.student_id2 as c3, 
                      ref_3.student_id3 as c4, 
                      ref_3.student_id3 as c5, 
                      ref_4.xxxxxxxx as c6, 
                      ref_2.student_id3 as c7
                    from 
                      students3 as ref_4
                    where ref_4.ttt =
-- 1845782132
 ref_3.student_id)) 
                and (((ref_2.student_id &&
-- 869520717
 null) 
                    or (ref_2.student_id2 <
-- 1479770750
 ref_2.student_id3)) 
                  or (ref_2.student_id3 is NULL))) 
              and ((1=1))))
      left join students as ref_5
      on ((null |
-- 72040742
 (select xxxxxxxx from students3)
              ) 
          and (ref_5.student_id2 MOD
-- 1238872211
 null))
    on (ref_3.student_id3 is not NULL)
where (null AND
-- 642972539
 subq_1.c6) 
  and (ref_3.student_id3 LIKE
-- 1198961787
 st_geomfromgeojson
-- 1311851486
(
      coalesce(case when (ref_2.student_id2 is NULL) 
            or (subq_1.c4 AND
-- 2077822962
 null) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        null),
      ref_3.student_id3))