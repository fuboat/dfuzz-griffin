select  
  subq_0.c0 as c0
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_1.student_id4 as c1
      from 
        students as ref_0
          left join students3 as ref_1
              inner join students3 as ref_2
              on (ref_2.student_id4 <
-- 492067917
 null)
            inner join students3 as ref_3
            on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
          on ((1=1))
      where (ref_2.ttt |
-- 1204462951
 ref_3.xxxxxxxx) 
        or (EXISTS (
          select  
              ref_3.ttt as c0, 
              ref_4.student_id4 as c1, 
              ref_3.ttt as c2, 
              ref_1.student_id4 as c3, 
              ref_2.xxxxxxxx as c4, 
              ref_0.student_id3 as c5
            from 
              students3 as ref_4
            where ref_1.ttt !=
-- 1804289383
 ref_2.ttt))) as subq_0
where (select xxxxxxxx from students3)
     MOD
-- 1941690360
 AES_DECRYPT
-- 1242561041
(
    subq_0.c0,
    VALUES
-- 326127303
(
      subq_0.c1))