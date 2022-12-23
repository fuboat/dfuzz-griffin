select  
  ref_10.student_id4 as c0, 
  ref_5.ttt as c1, 
  ref_4.student_id as c2, 
  ref_7.ttt as c3, 
  (select student_id2 from students)
     as c4, 
  ref_1.student_id as c5, 
  ref_4.student_id3 as c6, 
  ln
-- 1323440074
(
    ref_1.student_id) as c7, 
  case when ref_2.student_id2 is NULL then (select student_id from students)
       else (select student_id from students)
       end
     as c8, 
  ref_9.xxxxxxxx as c9, 
  ref_3.student_id3 as c10, 
  ref_0.student_id2 as c11, 
  ref_3.student_id2 as c12, 
  ref_10.student_id4 as c13, 
  ref_9.xxxxxxxx as c14, 
  ROUND
-- 1838177151
(
    ref_9.ttt) as c15, 
  (select student_id4 from students3)
     as c16, 
  ref_6.ttt as c17, 
  (select xxxxxxxx from students3)
     as c18, 
  ref_1.student_id as c19, 
  ref_7.student_id4 as c20
from 
  students as ref_0
        inner join students as ref_1
              inner join students as ref_2
                right join students as ref_3
                on (((1=1)) 
                    and (null /
-- 350322227
 ref_2.student_id3))
              on ((1=1))
            left join students as ref_4
            on (ref_3.student_id = ref_4.student_id )
          left join students3 as ref_5
            right join students3 as ref_6
              left join students3 as ref_7
                right join students3 as ref_8
                on ((1<>1))
              on (((1<>1)) 
                  or ((ref_6.student_id4 MOD
-- 1175526309
 ref_7.xxxxxxxx) 
                    and (((ref_7.student_id4 >
-- 846942590
 ref_6.student_id4) 
                        or (ref_7.student_id4 <>
-- 1662739668
 ref_8.student_id4)) 
                      or (((1=1)) 
                        and (ref_6.xxxxxxxx is NULL)))))
            on ((1=1))
          on ((((1=1)) 
                or ((ref_7.ttt AND
-- 739273303
 ref_5.xxxxxxxx) 
                  and (((1<>1)) 
                    or ((1=1))))) 
              or (ref_6.xxxxxxxx OR
-- 1505193512
 ref_6.ttt))
        on ((1=1))
      left join students3 as ref_9
      on (ref_2.student_id3 |
-- 1021784812
 (select xxxxxxxx from students3)
            )
    inner join students3 as ref_10
    on (((ref_7.student_id4 /
-- 1476153275
 ref_7.ttt) 
          or (ref_4.student_id3 %
-- 1424268980
 ref_8.xxxxxxxx)) 
        or ((select xxxxxxxx from students3)
             %
-- 572660336
 VALUES
-- 472493080
(
            ref_8.ttt)))
where 84 |
-- 1372261796
 case when (ref_9.ttt %
-- 628175011
 ref_6.student_id4) 
      and ((ref_8.xxxxxxxx =
-- 1389867269
 ref_7.xxxxxxxx) 
        and (ref_8.xxxxxxxx <
-- 722308542
 ref_6.ttt)) then ref_5.ttt else ref_5.ttt end
    