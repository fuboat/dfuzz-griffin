select  
  case when case when (select student_id4 from students3)
             &
-- 1133126168
 ref_3.ttt then ref_12.student_id4 else ref_12.student_id4 end
         <=
-- 501797827
 ref_2.student_id2 then ref_5.student_id3 else ref_5.student_id3 end
     as c0, 
  ref_7.xxxxxxxx as c1
from 
  students as ref_0
            right join students3 as ref_1
            on ((ref_1.ttt is not NULL) 
                or (ref_1.ttt OR
-- 111343390
 ref_0.student_id3))
          right join students as ref_2
          on (null =
-- 346212866
 ref_0.student_id3)
        right join students3 as ref_3
        on (ref_0.student_id = ref_3.student_id4 )
      right join students as ref_4
            inner join students as ref_5
                left join students as ref_6
                on ((null XOR
-- 236300691
 null) 
                    and ((ref_5.student_id3 OR
-- 630466327
 ref_6.student_id) 
                      and ((1<>1))))
              left join students3 as ref_7
              on (((null %
-- 1831265917
 ref_5.student_id2) 
                    and (((EXISTS (
                          select  
                              ref_5.student_id2 as c0, 
                              ref_6.student_id2 as c1, 
                              ref_7.ttt as c2, 
                              ref_6.student_id3 as c3, 
                              ref_8.student_id2 as c4, 
                              ref_5.student_id as c5, 
                              ref_5.student_id3 as c6, 
                              ref_5.student_id as c7, 
                              ref_8.student_id2 as c8, 
                              ref_5.student_id as c9, 
                              ref_5.student_id as c10
                            from 
                              students as ref_8
                            where (((1=1)) 
                                or ((1<>1))) 
                              or ((1<>1)))) 
                        or (ref_5.student_id is not NULL)) 
                      and (ref_7.student_id4 is not NULL))) 
                  or ((select student_id from students)
                       /
-- 1307347180
 null))
            on (ref_5.student_id2 is not NULL)
          left join students as ref_9
          on (78 &&
-- 1077829877
 ref_7.ttt)
        right join students as ref_10
        on (ref_5.student_id >=
-- 76912470
 ref_7.ttt)
      on ((ref_1.ttt ^
-- 1004012459
 ref_1.ttt) 
          or (ref_3.student_id4 is not NULL))
    inner join students3 as ref_11
      inner join students3 as ref_12
      on (ref_11.ttt = ref_12.ttt )
    on (ref_7.xxxxxxxx <
-- 545320585
 ref_10.student_id)
where case when (ref_11.ttt LIKE
-- 307294213
 ref_1.ttt) 
      and (ref_7.xxxxxxxx =
-- 1469703419
 (select student_id from students)
          ) then VALUES
-- 1882417411
(
      ref_3.xxxxxxxx) else VALUES
-- 1882417411
(
      ref_3.xxxxxxxx) end
     !=
-- 2008572202
 LAST_DAY
-- 6824859
(
    ref_0.student_id2)