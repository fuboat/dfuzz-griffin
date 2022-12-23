select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_2.xxxxxxxx as c1
      from 
        students as ref_0
              right join students as ref_1
              on (null <>
-- 1642548899
 null)
            right join students3 as ref_2
            on (((EXISTS (
                    select  
                        ref_1.student_id3 as c0
                      from 
                        students3 as ref_3
                      where (select student_id3 from students)
                           is NULL)) 
                  or (ref_2.ttt >
-- 2114937732
 ref_2.xxxxxxxx)) 
                and ((ref_2.ttt AND
-- 425245975
 ref_1.student_id3) 
                  or ((ref_1.student_id !=
-- 1365180540
 ref_0.student_id) 
                    or ((ref_1.student_id =
-- 324763920
 ref_2.student_id4) 
                      and (ref_0.student_id2 <
-- 740759355
 ref_2.xxxxxxxx)))))
          inner join students as ref_4
          on (ref_2.xxxxxxxx ||
-- 1265122573
 ref_1.student_id2)
      where (ref_2.xxxxxxxx !=
-- 336465782
 ref_2.ttt) 
        or (VALUES
-- 1615080262
(
            ref_2.ttt) ^
-- 802205057
 ref_1.student_id3)) as subq_0
where coalesce(case when (EXISTS (
          select  
              subq_0.c1 as c0, 
              37 as c1, 
              subq_0.c0 as c2
            from 
              students3 as ref_5
            where (((select student_id from students)
                     MOD
-- 1411328205
 ref_5.student_id4) 
                or (ref_5.student_id4 /
-- 2103318776
 ref_5.xxxxxxxx)) 
              and ((subq_0.c0 is NULL) 
                and (ref_5.ttt &&
-- 1330573317
 ref_5.ttt)))) 
        and (character_length
-- 1788175905
(
            subq_0.c0) >
-- 630668850
 (select student_id4 from students3)
            ) then case when (1=1) then 43 else 43 end
         else case when (1=1) then 43 else 43 end
         end
      ,
    UUID_TO_BIN
-- 1703610268
(
      JSON_MERGE_PRESERVE
-- 2087770711
(
        null,
        coalesce(48,
          64)))) !=
-- 783368690
 UUID_TO_BIN
-- 1588673369
(
    case when subq_0.c1 ||
-- 120306710
 subq_0.c1 then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
      ,
    96)