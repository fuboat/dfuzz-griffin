select  
  subq_1.c2 as c0, 
  subq_1.c0 as c1, 
  ref_2.student_id3 as c2, 
  subq_1.c0 as c3, 
  ref_1.ttt as c4, 
  ref_2.student_id3 as c5, 
  case when ref_1.ttt &&
-- 1687926652
 ref_3.student_id then subq_0.c0 else subq_0.c0 end
     as c6, 
  subq_0.c0 as c7
from 
  (select  
            ref_0.student_id4 as c0
          from 
            students3 as ref_0
          where (ref_0.xxxxxxxx *
-- 1911165193
 ref_0.ttt) 
            and ((ref_0.student_id4 AND
-- 1315209188
 ref_0.student_id4) 
              or (ref_0.xxxxxxxx is not NULL))) as subq_0
      right join students3 as ref_1
          inner join students as ref_2
          on (ref_1.ttt /
-- 1244316437
 ref_2.student_id2)
        right join students as ref_3
        on ((ref_1.ttt &
-- 1998898814
 ref_3.student_id2) 
            and ((select student_id from students)
                 is not NULL))
      on (((1<>1)) 
          and (ref_3.student_id *
-- 990892921
 ref_3.student_id))
    inner join (select  
          ref_5.xxxxxxxx as c0, 
          ref_5.xxxxxxxx as c1, 
          ref_5.student_id4 as c2
        from 
          students as ref_4
            inner join students3 as ref_5
                  inner join students3 as ref_6
                  on (ref_5.student_id4 >
-- 700108581
 ref_6.student_id4)
                left join students as ref_7
                on ((select ttt from students3)
                       XOR
-- 530498338
 ref_5.ttt)
              inner join students as ref_8
                left join students3 as ref_9
                on ((select student_id from students)
                       =
-- 697517721
 ref_9.ttt)
              on (ref_8.student_id3 ||
-- 2143124030
 ref_5.xxxxxxxx)
            on ((1=1))
        where ref_8.student_id LIKE
-- 1812282134
 ref_5.ttt) as subq_1
    on ((((subq_1.c1 &&
-- 631704567
 ref_1.ttt) 
            or (ref_1.ttt AND
-- 1886086990
 ref_1.student_id4)) 
          and ((subq_1.c0 <
-- 1285228804
 ref_1.ttt) 
            or ((ref_3.student_id3 |
-- 628974580
 ref_1.ttt) 
              and (ref_1.xxxxxxxx ^
-- 1272796157
 ref_1.ttt)))) 
        or (ref_1.ttt &
-- 1141616124
 ref_1.ttt))
where ref_3.student_id ^
-- 410228794
 case when (VALUES
-- 146266066
(
          ref_1.ttt) <
-- 1272469786
 ref_3.student_id) 
      or (case when (1<>1) then ref_2.student_id3 else ref_2.student_id3 end
           is not NULL) then INET_NTOA
-- 1918386023
(
      case when ((subq_1.c0 &&
-- 352406219
 (select xxxxxxxx from students3)
                ) 
            or (ref_1.ttt XOR
-- 530498338
 ref_1.ttt)) 
          and (ref_1.ttt =
-- 1070575321
 subq_1.c1) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
        ) else INET_NTOA
-- 1918386023
(
      case when ((subq_1.c0 &&
-- 352406219
 (select xxxxxxxx from students3)
                ) 
            or (ref_1.ttt XOR
-- 530498338
 ref_1.ttt)) 
          and (ref_1.ttt =
-- 1070575321
 subq_1.c1) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
        ) end
    