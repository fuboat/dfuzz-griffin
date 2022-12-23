select  
  nullif(subq_0.c0,
    subq_0.c0) as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  subq_0.c1 as c4, 
  subq_0.c1 as c5
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_2.student_id3 as c1
      from 
        students as ref_0
          left join students3 as ref_1
            right join students as ref_2
            on (ref_1.student_id4 XOR
-- 1647149314
 ref_1.xxxxxxxx)
          on (ref_1.ttt LIKE
-- 1328104339
 ref_1.xxxxxxxx)
      where ref_2.student_id3 XOR
-- 1983228458
 VALUES
-- 1612071710
(
          ref_1.ttt)) as subq_0
where case when subq_0.c0 is not NULL then nullif(nullif(case when null AND
-- 1886086990
 null then case when subq_0.c0 %
-- 412776091
 subq_0.c0 then null else null end
             else case when subq_0.c0 %
-- 412776091
 subq_0.c0 then null else null end
             end
          ,
        null),
      case when subq_0.c0 !=
-- 783368690
 coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) then case when subq_0.c1 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when subq_0.c1 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           end
        ) else nullif(nullif(case when null AND
-- 1886086990
 null then case when subq_0.c0 %
-- 412776091
 subq_0.c0 then null else null end
             else case when subq_0.c0 %
-- 412776091
 subq_0.c0 then null else null end
             end
          ,
        null),
      case when subq_0.c0 !=
-- 783368690
 coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) then case when subq_0.c1 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when subq_0.c1 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           end
        ) end
     =
-- 296864819
 FORMAT
-- 1899542553
(
    case when subq_0.c0 is NULL then case when ((select ttt from students3)
               !=
-- 596516649
 (select xxxxxxxx from students3)
              ) 
          or (subq_0.c1 !=
-- 35005211
 null) then JSON_PRETTY
-- 976668784
(
          (select xxxxxxxx from students3)
            ) else JSON_PRETTY
-- 976668784
(
          (select xxxxxxxx from students3)
            ) end
         else case when ((select ttt from students3)
               !=
-- 596516649
 (select xxxxxxxx from students3)
              ) 
          or (subq_0.c1 !=
-- 35005211
 null) then JSON_PRETTY
-- 976668784
(
          (select xxxxxxxx from students3)
            ) else JSON_PRETTY
-- 976668784
(
          (select xxxxxxxx from students3)
            ) end
         end
      ,
    subq_0.c1)