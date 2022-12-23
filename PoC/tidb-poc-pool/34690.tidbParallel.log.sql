select  
  COALESCE
-- 1254749154
(
    subq_0.c0) as c0, 
  subq_0.c5 as c1
from 
  (select  
        ref_0.ttt as c0, 
        ref_5.student_id3 as c1, 
        ref_3.ttt as c2, 
        ref_0.xxxxxxxx as c3, 
        ref_7.student_id2 as c4, 
        ref_7.student_id as c5, 
        ref_2.ttt as c6, 
        ref_1.ttt as c7
      from 
        students3 as ref_0
            inner join students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.xxxxxxxx &&
-- 631704567
 ref_1.student_id4)
            on (ref_2.xxxxxxxx MOD
-- 1186631626
 ref_2.student_id4)
          inner join students3 as ref_3
            inner join students3 as ref_4
              left join students as ref_5
                right join students3 as ref_6
                  left join students as ref_7
                  on (ref_6.ttt is not NULL)
                on ((1<>1))
              on (ref_4.xxxxxxxx %
-- 1159126505
 ref_4.xxxxxxxx)
            on (ref_6.xxxxxxxx !=
-- 1101513929
 null)
          on (ref_2.student_id4 = ref_6.student_id4 )
      where ref_3.ttt /
-- 1982275856
 VALUES
-- 540380270
(
          ref_6.student_id4)) as subq_0
where nullif(subq_0.c0,
    (select ttt from students3)
      ) <
-- 532670688
 subq_0.c5