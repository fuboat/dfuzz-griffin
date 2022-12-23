select  
  coalesce(ref_8.student_id4,
    subq_1.c1) as c0, 
  ref_3.student_id as c1, 
  ref_6.student_id as c2, 
  ref_5.ttt as c3, 
  (select student_id4 from students3)
     as c4, 
  (select student_id2 from students)
     as c5, 
  case when (subq_0.c9 !=
-- 1278893608
 ref_5.xxxxxxxx) 
      or (75 is not NULL) then case when subq_0.c0 *
-- 1246951700
 ref_10.xxxxxxxx then ref_11.student_id2 else ref_11.student_id2 end
       else case when subq_0.c0 *
-- 1246951700
 ref_10.xxxxxxxx then ref_11.student_id2 else ref_11.student_id2 end
       end
     as c6, 
  ref_6.student_id as c7
from 
  (select  
                ref_0.ttt as c0, 
                ref_0.ttt as c1, 
                ref_0.student_id4 as c2, 
                ref_0.ttt as c3, 
                ref_0.ttt as c4, 
                ref_0.student_id4 as c5, 
                ref_0.ttt as c6, 
                ref_0.student_id4 as c7, 
                ref_0.xxxxxxxx as c8, 
                ref_0.ttt as c9, 
                ref_0.ttt as c10
              from 
                students3 as ref_0
              where ref_0.ttt ||
-- 1711345075
 ref_0.student_id4) as subq_0
          right join students3 as ref_1
              inner join students as ref_2
              on (ref_1.ttt ||
-- 1711345075
 (select student_id4 from students3)
                    )
            right join students as ref_3
            on (ref_1.ttt !=
-- 240738543
 ref_3.student_id)
          on ((1<>1))
        inner join students as ref_4
        on (ref_3.student_id2 AND
-- 840791588
 subq_0.c10)
      inner join students3 as ref_5
          right join students as ref_6
          on (ref_5.ttt !=
-- 228756837
 ref_5.ttt)
        inner join (select  
                ref_7.student_id2 as c0, 
                ref_7.student_id2 as c1, 
                (select ttt from students3)
                   as c2, 
                ref_7.student_id2 as c3, 
                ref_7.student_id2 as c4, 
                ref_7.student_id2 as c5, 
                ref_7.student_id2 as c6, 
                ref_7.student_id as c7, 
                ref_7.student_id as c8, 
                ref_7.student_id as c9, 
                ref_7.student_id as c10, 
                ref_7.student_id2 as c11, 
                ref_7.student_id2 as c12, 
                ref_7.student_id as c13, 
                ref_7.student_id3 as c14, 
                ref_7.student_id3 as c15, 
                2 as c16, 
                ref_7.student_id3 as c17, 
                ref_7.student_id3 as c18, 
                26 as c19, 
                ref_7.student_id3 as c20, 
                ref_7.student_id2 as c21, 
                ref_7.student_id2 as c22, 
                ref_7.student_id as c23, 
                ref_7.student_id3 as c24, 
                ref_7.student_id2 as c25, 
                ref_7.student_id2 as c26
              from 
                students as ref_7
              where (ref_7.student_id2 OR
-- 1944378903
 null) 
                or (null =
-- 226510302
 (select xxxxxxxx from students3)
                    )) as subq_1
          inner join students3 as ref_8
          on ((subq_1.c2 %
-- 2110518776
 ref_8.xxxxxxxx) 
              or ((1<>1)))
        on (subq_1.c22 !=
-- 1023421465
 subq_1.c2)
      on (subq_0.c9 MOD
-- 1187284596
 subq_1.c22)
    left join students as ref_9
        inner join students3 as ref_10
        on (ref_9.student_id =
-- 940094764
 ref_10.xxxxxxxx)
      inner join students as ref_11
      on (ref_10.ttt =
-- 1204070909
 ref_11.student_id)
    on (ref_5.xxxxxxxx LIKE
-- 1413792150
 subq_0.c9)
where VALUES
-- 988566858
(
    ref_8.xxxxxxxx) =
-- 940094764
 ref_1.xxxxxxxx