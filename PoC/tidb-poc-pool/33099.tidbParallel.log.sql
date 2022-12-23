select  
  76 as c0
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.ttt as c2, 
            ref_0.ttt as c3, 
            86 as c4, 
            ref_0.ttt as c5, 
            ref_0.ttt as c6
          from 
            students3 as ref_0
          where ref_0.student_id4 ^
-- 1204275569
 ref_0.ttt) as subq_0
      left join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id2 &&
-- 822890675
 null)
            inner join students3 as ref_3
            on (ref_3.ttt /
-- 1139901474
 ref_3.xxxxxxxx)
          inner join students3 as ref_4
            inner join students3 as ref_5
            on (ref_4.xxxxxxxx <>
-- 1065103348
 ref_4.xxxxxxxx)
          on (((1<>1)) 
              or (ref_5.ttt ^
-- 1675518157
 ref_5.student_id4))
        inner join students3 as ref_6
          inner join students as ref_7
            inner join students as ref_8
            on ((select ttt from students3)
                   ||
-- 1965421244
 ref_8.student_id2)
          on ((ref_6.ttt is NULL) 
              or (ref_6.xxxxxxxx >
-- 1858721860
 ref_8.student_id))
        on ((ref_6.xxxxxxxx is NULL) 
            or (ref_3.xxxxxxxx <=
-- 1665947468
 ref_3.xxxxxxxx))
      on (ref_8.student_id2 XOR
-- 1376035217
 ref_8.student_id3)
    left join (select  
          ref_10.xxxxxxxx as c0, 
          ref_10.ttt as c1, 
          ref_10.student_id4 as c2, 
          ref_9.student_id2 as c3
        from 
          students as ref_9
            inner join students3 as ref_10
            on ((ref_10.student_id4 XOR
-- 1376035217
 ref_9.student_id) 
                or (ref_10.ttt ||
-- 845563291
 ref_10.xxxxxxxx))
        where (1=1)) as subq_1
    on (subq_0.c5 ^
-- 1635550270
 ref_3.xxxxxxxx)
where LEFT
-- 353056618
(
    subq_0.c6,
    VALUES
-- 63056055
(
      ref_6.ttt)) <=
-- 1569229320
 STR_TO_DATE
-- 1387908846
(
    ref_7.student_id2,
    ref_4.xxxxxxxx)