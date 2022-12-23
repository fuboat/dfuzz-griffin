select  
  ref_10.student_id3 as c0, 
  ref_10.student_id as c1, 
  (select student_id2 from students)
     as c2, 
  least
-- 1229922580
(
    (select student_id4 from students3)
      ,
    ref_3.ttt) as c3, 
  ref_7.ttt as c4, 
  case when (null &
-- 1367426141
 (select student_id from students)
          ) 
      or (ref_9.student_id AND
-- 1714066612
 ref_6.student_id) then subq_0.c0 else subq_0.c0 end
     as c5, 
  ref_9.student_id3 as c6, 
  ref_10.student_id2 as c7, 
  ref_7.ttt as c8, 
  ref_5.xxxxxxxx as c9, 
  ref_6.student_id as c10, 
  ref_7.xxxxxxxx as c11
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
            left join students3 as ref_1
            on (ref_0.student_id4 !=
-- 1016685695
 ref_0.ttt)
        where ref_0.student_id4 |
-- 1295059017
 ref_1.student_id4) as subq_0
    inner join students as ref_2
            right join students3 as ref_3
            on (ref_2.student_id3 >=
-- 712838100
 ref_2.student_id2)
          inner join students3 as ref_4
              inner join students3 as ref_5
              on ((1<>1))
            inner join students as ref_6
              inner join students3 as ref_7
              on (ref_7.ttt OR
-- 7297277
 ref_7.ttt)
            on ((1=1))
          on (ref_3.xxxxxxxx <
-- 1002934134
 ref_6.student_id3)
        inner join students3 as ref_8
          left join students as ref_9
          on ((ref_9.student_id2 <>
-- 978229010
 ref_8.student_id4) 
              and ((null !=
-- 2131871222
 ref_8.ttt) 
                or ((select student_id4 from students3)
                     ||
-- 693203309
 ref_8.xxxxxxxx)))
        on (((1<>1)) 
            or ((ref_2.student_id >
-- 1558818427
 ref_7.ttt) 
              and (ref_4.xxxxxxxx is not NULL)))
      left join students as ref_10
      on (((ref_10.student_id =
-- 249322792
 ref_5.xxxxxxxx) 
            and (((ref_5.ttt >
-- 1319146885
 (select ttt from students3)
                    ) 
                or (ref_4.xxxxxxxx %
-- 511066057
 ref_5.xxxxxxxx)) 
              and (((ref_3.xxxxxxxx &
-- 544840575
 ref_8.xxxxxxxx) 
                  and (ref_3.ttt =
-- 535556805
 ref_7.xxxxxxxx)) 
                or (ref_5.ttt ^
-- 1997343155
 ref_5.ttt)))) 
          or (ref_2.student_id2 <
-- 1700684580
 70))
    on (ref_3.xxxxxxxx &&
-- 1936526797
 ref_8.ttt)
where (select xxxxxxxx from students3)
     >=
-- 1024583019
 case when (VALUES
-- 1520764736
(
          ref_7.xxxxxxxx) &
-- 970339393
 ref_8.ttt) 
      or (null MOD
-- 250374036
 ref_7.ttt) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
    