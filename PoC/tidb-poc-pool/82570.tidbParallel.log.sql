select  
  subq_0.c3 as c0, 
  28 as c1, 
  subq_0.c3 as c2, 
  subq_0.c2 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_3.student_id4 as c0, 
        ref_0.student_id as c1, 
        ref_2.student_id as c2, 
        ref_0.student_id as c3
      from 
        students as ref_0
          left join students3 as ref_1
            left join students as ref_2
                inner join students3 as ref_3
                on (ref_2.student_id3 is not NULL)
              inner join students as ref_4
              on ((select xxxxxxxx from students3)
                     ^
-- 802205057
 ref_3.ttt)
            on (ref_3.ttt LIKE
-- 1186090428
 ref_3.xxxxxxxx)
          on (ref_4.student_id2 MOD
-- 1450956042
 ref_4.student_id3)
      where null ||
-- 1646478179
 ref_1.xxxxxxxx) as subq_0
where (nullif(VALUES
-- 336428585
(
        subq_0.c0),
      case when subq_0.c2 is not NULL then md5
-- 1820445510
(
          JSON_VALID
-- 1984313970
(
            null)) else md5
-- 1820445510
(
          JSON_VALID
-- 1984313970
(
            null)) end
        ) <
-- 492067917
 subq_0.c1) 
  and (subq_0.c2 <>
-- 1501252996
 case when (EXISTS (
          select  
              ref_5.student_id3 as c0
            from 
              students as ref_5
            where EXISTS (
              select  
                  8 as c0
                from 
                  students3 as ref_6
                where ref_6.ttt <>
-- 7684930
 subq_0.c0))) 
        or (subq_0.c1 MOD
-- 337453826
 case when (select xxxxxxxx from students3)
                 OR
-- 1095966189
 null then null else null end
            ) then (select ttt from students3)
         else (select ttt from students3)
         end
      )