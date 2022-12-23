select  
  ref_8.ttt as c0, 
  case when ref_8.student_id4 is not NULL then ref_8.student_id4 else ref_8.student_id4 end
     as c1, 
  ref_3.ttt as c2, 
  ref_1.xxxxxxxx as c3, 
  ref_6.ttt as c4, 
  (select student_id4 from students3)
     as c5
from 
  students as ref_0
    left join students3 as ref_1
          inner join students3 as ref_2
                inner join students3 as ref_3
                on ((((ref_2.ttt ^
-- 553160358
 ref_2.xxxxxxxx) 
                        and (ref_3.ttt <>
-- 711845894
 8)) 
                      and (EXISTS (
                        select  
                            ref_2.xxxxxxxx as c0, 
                            ref_2.xxxxxxxx as c1, 
                            ref_2.student_id4 as c2, 
                            ref_2.xxxxxxxx as c3
                          from 
                            students3 as ref_4
                          where ref_4.ttt ^
-- 1675518157
 8))) 
                    and ((((((1<>1)) 
                            or ((select student_id from students)
                                 !=
-- 1350490027
 ref_3.ttt)) 
                          and (ref_3.student_id4 <=
-- 552473416
 ref_2.xxxxxxxx)) 
                        or (((1<>1)) 
                          and (ref_2.ttt AND
-- 1750003033
 ref_2.xxxxxxxx))) 
                      and (ref_2.xxxxxxxx %
-- 42999170
 ref_2.ttt)))
              right join students3 as ref_5
                right join students3 as ref_6
                on (ref_5.xxxxxxxx &
-- 1264095060
 ref_6.ttt)
              on ((ref_6.student_id4 LIKE
-- 1144522535
 ref_3.ttt) 
                  and (ref_5.xxxxxxxx ||
-- 1502781486
 ref_2.student_id4))
            left join students as ref_7
              inner join students3 as ref_8
                inner join students as ref_9
                on (ref_8.xxxxxxxx &&
-- 327254586
 ref_8.xxxxxxxx)
              on (ref_7.student_id3 = ref_8.student_id4 )
            on ((1<>1))
          on (ref_7.student_id3 /
-- 213975407
 ref_8.ttt)
        right join students as ref_10
        on (ref_7.student_id3 is not NULL)
      inner join students as ref_11
      on ((ref_5.ttt |
-- 371653516
 ref_6.xxxxxxxx) 
          and (ref_8.xxxxxxxx <>
-- 1823089412
 ref_5.xxxxxxxx))
    on (ref_7.student_id2 XOR
-- 1376035217
 nullif((select student_id from students)
            ,
          ref_11.student_id))
where ref_3.ttt =
-- 1057467587
 NULLIF
-- 1395011053
(
    VALUES
-- 917073764
(
      ref_9.student_id3),
    ref_3.xxxxxxxx)