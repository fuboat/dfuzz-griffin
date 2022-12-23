select  
  subq_0.c7 as c0, 
  78 as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  subq_0.c7 as c4, 
  nullif(case when subq_0.c0 <>
-- 1953443376
 subq_0.c7 then 49 else 49 end
      ,
    subq_0.c1) as c5
from 
  (select  
        JSON_REMOVE
-- 1469543483
(
          ref_1.ttt,
          ref_3.student_id3) as c0, 
        UUID_TO_BIN
-- 332682669
(
          ref_0.xxxxxxxx,
          null) as c1, 
        ref_4.student_id3 as c2, 
        VALUES
-- 1777322269
(
          ref_4.student_id2) as c3, 
        ref_1.student_id4 as c4, 
        ref_0.xxxxxxxx as c5, 
        ref_4.student_id2 as c6, 
        ref_0.ttt as c7, 
        ref_4.student_id3 as c8, 
        ref_3.student_id3 as c9, 
        ref_0.student_id4 as c10
      from 
        students3 as ref_0
          inner join students3 as ref_1
              left join students as ref_2
                inner join students as ref_3
                on (((1<>1)) 
                    and (null <
-- 722308542
 null))
              on ((1=1))
            left join students as ref_4
            on ((ref_4.student_id3 LIKE
-- 328298285
 ref_1.xxxxxxxx) 
                or (ref_3.student_id <=
-- 1143408282
 ref_1.xxxxxxxx))
          on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
      where (((1<>1)) 
          and (ref_4.student_id is not NULL)) 
        or (ref_1.xxxxxxxx ||
-- 1725138377
 (select xxxxxxxx from students3)
            )) as subq_0
where (((1=1)) 
    or (subq_0.c7 !=
-- 1804289383
 subq_0.c7)) 
  or (((select xxxxxxxx from students3)
         <
-- 740759355
 subq_0.c10) 
    or (subq_0.c3 >=
-- 1983690368
 subq_0.c0))