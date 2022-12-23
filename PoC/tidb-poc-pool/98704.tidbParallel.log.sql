select  
  subq_0.c2 as c0, 
  subq_1.c1 as c1, 
  (select student_id2 from students)
     as c2, 
  ref_0.xxxxxxxx as c3, 
  subq_1.c2 as c4, 
  (select student_id3 from students)
     as c5, 
  ref_12.student_id4 as c6, 
  case when (1=1) then ref_13.student_id3 else ref_13.student_id3 end
     as c7, 
  (select student_id from students)
     as c8
from 
  students3 as ref_0
      inner join (select  
            ref_1.ttt as c0, 
            ref_1.ttt as c1, 
            ref_1.ttt as c2
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on ((ref_2.xxxxxxxx AND
-- 154947556
 ref_2.ttt) 
                  or (ref_2.ttt is NULL))
          where ref_1.ttt %
-- 1073234459
 ref_1.ttt) as subq_0
      on (ref_0.ttt = subq_0.c0 )
    inner join (select  
              ref_3.xxxxxxxx as c0, 
              ref_3.student_id4 as c1, 
              ref_3.student_id4 as c2, 
              ref_4.ttt as c3, 
              ref_4.ttt as c4, 
              ref_4.student_id4 as c5, 
              ref_4.student_id4 as c6, 
              ref_4.ttt as c7, 
              ref_4.xxxxxxxx as c8, 
              ref_3.student_id4 as c9
            from 
              students3 as ref_3
                right join students3 as ref_4
                on (ref_4.ttt ^
-- 1861405029
 ref_4.ttt)
            where ((1=1)) 
              and ((ref_4.xxxxxxxx <=
-- 1807396540
 ref_4.xxxxxxxx) 
                or (ref_3.ttt ^
-- 1861405029
 ref_4.ttt))) as subq_1
        left join (select  
              ref_5.ttt as c0, 
              ref_5.ttt as c1, 
              ref_5.xxxxxxxx as c2, 
              ref_5.xxxxxxxx as c3, 
              ref_5.xxxxxxxx as c4, 
              ref_5.student_id4 as c5, 
              ref_5.ttt as c6, 
              ref_5.student_id4 as c7, 
              ref_5.xxxxxxxx as c8, 
              ref_5.ttt as c9, 
              ref_5.student_id4 as c10, 
              ref_5.ttt as c11, 
              ref_5.student_id4 as c12, 
              ref_5.xxxxxxxx as c13, 
              ref_5.xxxxxxxx as c14, 
              ref_5.xxxxxxxx as c15, 
              (select xxxxxxxx from students3)
                 as c16, 
              ref_5.xxxxxxxx as c17, 
              ref_5.ttt as c18, 
              ref_5.xxxxxxxx as c19, 
              26 as c20, 
              ref_5.xxxxxxxx as c21, 
              ref_5.xxxxxxxx as c22, 
              ref_5.student_id4 as c23, 
              ref_5.student_id4 as c24, 
              ref_5.ttt as c25
            from 
              students3 as ref_5
            where ref_5.xxxxxxxx XOR
-- 736386915
 ref_5.ttt) as subq_2
        on (subq_2.c10 <>
-- 2065872983
 subq_2.c17)
      right join students as ref_6
              left join students as ref_7
                inner join students3 as ref_8
                on (ref_8.student_id4 LIKE
-- 1288494662
 ref_8.xxxxxxxx)
              on ((1<>1))
            right join students as ref_9
            on (ref_8.xxxxxxxx !=
-- 1842212218
 ref_8.xxxxxxxx)
          left join students3 as ref_10
              inner join students as ref_11
              on (ref_10.xxxxxxxx is NULL)
            inner join students3 as ref_12
              inner join students as ref_13
              on (ref_12.ttt AND
-- 1693914996
 ref_12.xxxxxxxx)
            on (ref_10.ttt = ref_12.ttt )
          on (ref_10.xxxxxxxx >=
-- 583280913
 ref_9.student_id3)
        right join students3 as ref_14
        on (ref_12.ttt &
-- 1805663368
 (select ttt from students3)
              )
      on ((subq_1.c7 is NULL) 
          or (subq_2.c10 |
-- 2060792787
 subq_1.c4))
    on ((ref_9.student_id3 XOR
-- 1244290466
 subq_2.c21) 
        or (subq_2.c22 =
-- 2092235612
 ref_12.student_id4))
where POW
-- 294194587
(
    VALUES
-- 1129944935
(
      ref_7.student_id),
    subq_2.c17) >=
-- 2130219693
 EXP
-- 97111452
(
    subq_1.c7)