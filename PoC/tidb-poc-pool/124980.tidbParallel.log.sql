select  
  IS_UUID
-- 1592991384
(
    subq_1.c0) as c0, 
  subq_1.c2 as c1, 
  subq_1.c0 as c2, 
  nullif(subq_1.c2,
    subq_1.c1) as c3, 
  subq_1.c0 as c4, 
  coalesce(subq_1.c1,
    subq_1.c1) as c5
from 
  (select  
        ref_1.ttt as c0, 
        subq_0.c0 as c1, 
        ref_3.student_id as c2
      from 
        (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id as c3
              from 
                students as ref_0
              where null &&
-- 1469669516
 null) as subq_0
          right join students3 as ref_1
              right join students3 as ref_2
              on (ref_2.student_id4 %
-- 1199709539
 ref_1.student_id4)
            right join students as ref_3
            on (ref_2.student_id4 = ref_3.student_id )
          on ((subq_0.c1 ^
-- 1320235362
 ref_1.xxxxxxxx) 
              or (subq_0.c1 is not NULL))
      where ref_1.xxxxxxxx is NULL) as subq_1
where (VALUES
-- 1928170170
(
      subq_1.c2) AND
-- 1646400734
 (select xxxxxxxx from students3)
      ) 
  or (case when JSON_MERGE_PRESERVE
-- 627423304
(
          (select xxxxxxxx from students3)
            ,
          (select student_id from students)
            ) <
-- 1117830110
 DAYOFMONTH
-- 161477504
(
          subq_1.c0) then null else null end
       =
-- 1799419879
 case when (((select xxxxxxxx from students3)
               <
-- 1017309884
 subq_1.c0) 
          and (subq_1.c1 &
-- 414930983
 subq_1.c1)) 
        or (((1=1)) 
          and ((select xxxxxxxx from students3)
               !=
-- 195958573
 subq_1.c0)) then MOD
-- 889531794
(
        null,
        subq_1.c2) else MOD
-- 889531794
(
        null,
        subq_1.c2) end
      )