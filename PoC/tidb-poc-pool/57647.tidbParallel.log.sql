select  
  subq_0.c2 as c0, 
  ref_0.xxxxxxxx as c1, 
  ref_0.ttt as c2, 
  subq_0.c0 as c3, 
  ref_0.student_id4 as c4
from 
  students3 as ref_0
    inner join (select  
          case when (((1=1)) 
                or ((ref_4.student_id4 MOD
-- 1748349614
 ref_2.xxxxxxxx) 
                  or (ref_3.xxxxxxxx AND
-- 1395132002
 ref_3.student_id4))) 
              and (null <=
-- 1494613810
 ref_4.ttt) then (select student_id3 from students)
               else (select student_id3 from students)
               end
             as c0, 
          (select student_id4 from students3)
             as c1, 
          ref_4.student_id4 as c2, 
          ref_2.ttt as c3, 
          ref_4.xxxxxxxx as c4, 
          ref_3.ttt as c5
        from 
          students as ref_1
                left join students3 as ref_2
                on (ref_1.student_id2 = ref_2.student_id4 )
              left join students3 as ref_3
              on (ref_1.student_id2 = ref_3.student_id4 )
            inner join students3 as ref_4
            on ((ref_1.student_id3 ^
-- 1210359231
 ref_4.xxxxxxxx) 
                and (ref_4.ttt OR
-- 1708302647
 ref_2.ttt))
        where (1=1)) as subq_0
    on (ref_0.student_id4 = subq_0.c0 )
where ((EXISTS (
      select  
          ref_9.xxxxxxxx as c0, 
          ref_5.student_id4 as c1
        from 
          students3 as ref_5
              inner join students as ref_6
                inner join students as ref_7
                on (ref_0.xxxxxxxx is NULL)
              on (((((ref_5.xxxxxxxx XOR
-- 1635550270
 ref_5.xxxxxxxx) 
                        or ((ref_6.student_id2 LIKE
-- 1329202900
 ref_5.student_id4) 
                          or (subq_0.c4 /
-- 165344818
 ref_0.xxxxxxxx))) 
                      and (ref_0.xxxxxxxx ||
-- 1500474762
 ref_0.ttt)) 
                    or (subq_0.c0 &
-- 491705403
 ref_5.student_id4)) 
                  or ((EXISTS (
                      select  
                          ref_5.ttt as c0, 
                          ref_6.student_id as c1, 
                          ref_0.ttt as c2, 
                          ref_5.student_id4 as c3, 
                          subq_0.c0 as c4
                        from 
                          students3 as ref_8
                        where ref_8.xxxxxxxx /
-- 1067854538
 (select student_id4 from students3)
                            )) 
                    or ((1=1))))
            inner join students3 as ref_9
            on (ref_6.student_id3 = ref_9.student_id4 )
        where ref_6.student_id3 is not NULL)) 
    and ((VALUES
-- 425380177
(
          subq_0.c4) &
-- 1374344043
 subq_0.c4) 
      and ((ref_0.xxxxxxxx <>
-- 625032172
 subq_0.c2) 
        or ((subq_0.c4 &&
-- 327254586
 subq_0.c0) 
          and (ref_0.ttt <
-- 1398295499
 subq_0.c4))))) 
  or (subq_0.c0 <>
-- 437116466
 subq_0.c5)