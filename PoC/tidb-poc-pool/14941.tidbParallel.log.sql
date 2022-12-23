select  
  (select ttt from students3)
     as c0, 
  CHAR
-- 620111994
(
    subq_1.c7) as c1, 
  subq_1.c4 as c2, 
  subq_1.c9 as c3, 
  subq_1.c0 as c4, 
  subq_1.c3 as c5, 
  nullif(case when subq_1.c3 |
-- 1426647847
 subq_1.c9 then subq_1.c9 else subq_1.c9 end
      ,
    subq_1.c6) as c6, 
  15 as c7, 
  subq_1.c1 as c8, 
  21 as c9, 
  subq_1.c5 as c10
from 
  (select  
        ref_5.ttt as c0, 
        ref_0.student_id as c1, 
        ref_1.student_id3 as c2, 
        ref_2.ttt as c3, 
        45 as c4, 
        ref_1.student_id3 as c5, 
        ref_1.student_id3 as c6, 
        ref_5.student_id4 as c7, 
        ref_4.student_id4 as c8, 
        72 as c9
      from 
        students as ref_0
              right join students as ref_1
              on (ref_0.student_id3 = ref_1.student_id )
            inner join students3 as ref_2
                right join students3 as ref_3
                on ((ref_2.ttt MOD
-- 1682613748
 ref_2.xxxxxxxx) 
                    and (ref_2.xxxxxxxx AND
-- 752027138
 ref_2.student_id4))
              inner join students3 as ref_4
                inner join students3 as ref_5
                on (ref_5.xxxxxxxx AND
-- 1987563924
 ref_5.ttt)
              on (ref_4.student_id4 &&
-- 2115172467
 ref_3.ttt)
            on (ref_1.student_id3 = ref_2.student_id4 )
          left join (select  
                ref_6.student_id4 as c0, 
                ref_6.student_id4 as c1, 
                ref_6.ttt as c2
              from 
                students3 as ref_6
              where ref_6.student_id4 is NULL) as subq_0
          on (ref_4.ttt = subq_0.c2 )
      where (1=1)) as subq_1
where subq_1.c1 =
-- 245553303
 VALUES
-- 833263497
(
    subq_1.c4)