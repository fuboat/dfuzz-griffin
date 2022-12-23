select  
  subq_0.c0 as c0, 
  coalesce(subq_0.c1,
    subq_0.c1) as c1, 
  15 as c2, 
  90 as c3, 
  subq_0.c1 as c4, 
  subq_0.c1 as c5, 
  subq_0.c1 as c6, 
  subq_0.c0 as c7, 
  subq_0.c1 as c8, 
  subq_0.c1 as c9, 
  subq_0.c1 as c10, 
  subq_0.c0 as c11, 
  subq_0.c1 as c12, 
  subq_0.c1 as c13, 
  subq_0.c1 as c14, 
  case when subq_0.c0 OR
-- 899944377
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
     as c15, 
  nullif(subq_0.c0,
    subq_0.c0) as c16
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_2.student_id3 as c1
      from 
        students3 as ref_0
            right join students as ref_1
            on ((ref_1.student_id2 is NULL) 
                and (14 is NULL))
          left join students as ref_2
          on (ref_2.student_id3 AND
-- 540609827
 ref_0.ttt)
      where ref_1.student_id3 %
-- 2030039552
 (select xxxxxxxx from students3)
          ) as subq_0
where (VALUES
-- 1779987633
(
      subq_0.c0) |
-- 1550075151
 subq_0.c1) 
  or (case when ((select ttt from students3)
             <=
-- 955748206
 subq_0.c1) 
        and (EXISTS (
          select  
              subq_0.c0 as c0, 
              ref_3.student_id2 as c1
            from 
              students as ref_3
            where (select ttt from students3)
                 !=
-- 1346047281
 null)) then case when SHA1
-- 1258314884
(
            null) LIKE
-- 1365572144
 (select xxxxxxxx from students3)
             then null else null end
         else case when SHA1
-- 1258314884
(
            null) LIKE
-- 1365572144
 (select xxxxxxxx from students3)
             then null else null end
         end
       MOD
-- 1964717813
 case when (1<>1) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )