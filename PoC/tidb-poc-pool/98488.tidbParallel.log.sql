select  
  nullif(subq_2.c0,
    subq_2.c1) as c0, 
  subq_0.c1 as c1, 
  case when subq_0.c1 OR
-- 114921437
 subq_2.c0 then subq_2.c1 else subq_2.c1 end
     as c2, 
  subq_0.c0 as c3, 
  (select ttt from students3)
     as c4, 
  subq_2.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8
from 
  (select  
          case when null /
-- 1240156349
 (select ttt from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where (ref_0.student_id2 is NULL) 
          or (ref_0.student_id3 ||
-- 1144177501
 ref_0.student_id3)) as subq_0
    right join (select  
          subq_1.c3 as c0, 
          subq_1.c2 as c1
        from 
          (select  
                ref_1.student_id4 as c0, 
                ref_1.ttt as c1, 
                ref_2.student_id2 as c2, 
                ref_2.student_id2 as c3, 
                ref_2.student_id3 as c4, 
                ref_1.student_id4 as c5, 
                ref_1.xxxxxxxx as c6, 
                ref_2.student_id3 as c7, 
                ref_2.student_id3 as c8
              from 
                students3 as ref_1
                  right join students as ref_2
                  on (ref_1.xxxxxxxx MOD
-- 146243684
 ref_1.xxxxxxxx)
              where ref_1.ttt /
-- 1240156349
 ref_1.ttt) as subq_1
        where subq_1.c6 is NULL) as subq_2
    on ((1<>1))
where case when case when ((1<>1)) 
          and (subq_0.c0 |
-- 273063951
 (select ttt from students3)
              ) then case when (1<>1) then subq_0.c1 else subq_0.c1 end
           else case when (1<>1) then subq_0.c1 else subq_0.c1 end
           end
         &&
-- 717868312
 nullif(VALUES
-- 507139204
(
          subq_0.c1),
        (select ttt from students3)
          ) then nullif(case when subq_2.c1 is not NULL then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      null) else nullif(case when subq_2.c1 is not NULL then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      null) end
     =
-- 1883563305
 case when (subq_0.c0 LIKE
-- 5814191
 coalesce(subq_0.c0,
          subq_0.c0)) 
      or ((select xxxxxxxx from students3)
           XOR
-- 1434471058
 subq_2.c1) then subq_0.c0 else subq_0.c0 end
    