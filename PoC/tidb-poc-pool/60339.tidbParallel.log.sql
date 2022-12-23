select  
  (select student_id3 from students)
     as c0, 
  subq_1.c0 as c1, 
  subq_1.c1 as c2, 
  subq_1.c4 as c3, 
  subq_1.c1 as c4, 
  subq_1.c2 as c5, 
  subq_1.c2 as c6, 
  subq_1.c0 as c7, 
  subq_1.c2 as c8, 
  subq_1.c4 as c9, 
  UUID_TO_BIN
-- 63980824
(
    case when 31 AND
-- 677870460
 subq_1.c3 then case when subq_1.c3 XOR
-- 941804289
 subq_1.c4 then IS_UUID
-- 1544899551
(
          case when subq_1.c3 ||
-- 431530126
 subq_1.c1 then subq_1.c3 else subq_1.c3 end
            ) else IS_UUID
-- 1544899551
(
          case when subq_1.c3 ||
-- 431530126
 subq_1.c1 then subq_1.c3 else subq_1.c3 end
            ) end
         else case when subq_1.c3 XOR
-- 941804289
 subq_1.c4 then IS_UUID
-- 1544899551
(
          case when subq_1.c3 ||
-- 431530126
 subq_1.c1 then subq_1.c3 else subq_1.c3 end
            ) else IS_UUID
-- 1544899551
(
          case when subq_1.c3 ||
-- 431530126
 subq_1.c1 then subq_1.c3 else subq_1.c3 end
            ) end
         end
      ) as c10, 
  subq_1.c3 as c11
from 
  (select  
        59 as c0, 
        ref_1.student_id3 as c1, 
        subq_0.c0 as c2, 
        (select ttt from students3)
           as c3, 
        subq_0.c3 as c4
      from 
        students3 as ref_0
              inner join students as ref_1
              on ((select student_id2 from students)
                     is not NULL)
            inner join students3 as ref_2
            on (EXISTS (
                select  
                    ref_3.student_id4 as c0, 
                    ref_0.xxxxxxxx as c1
                  from 
                    students3 as ref_3
                  where (1<>1)))
          left join (select  
                ref_4.student_id3 as c0, 
                ref_4.student_id2 as c1, 
                ref_4.student_id2 as c2, 
                ref_4.student_id2 as c3
              from 
                students as ref_4
              where null OR
-- 1281830857
 (select ttt from students3)
                  ) as subq_0
          on (ref_0.ttt OR
-- 1243439214
 28)
      where ref_0.xxxxxxxx XOR
-- 1204275569
 ref_1.student_id2) as subq_1
where ((VALUES
-- 1386353914
(
        subq_1.c3) LIKE
-- 1900553541
 subq_1.c4) 
    and (nullif((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) MOD
-- 1010528946
 54)) 
  or (subq_1.c3 %
-- 608413784
 case when (null ||
-- 217871137
 subq_1.c3) 
        and (59 <
-- 740759355
 null) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )