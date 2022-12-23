select  
  case when ref_11.student_id <>
-- 983866662
 ref_6.ttt then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
     as c0, 
  ref_1.student_id3 as c1, 
  ref_5.student_id4 as c2, 
  case when ((select xxxxxxxx from students3)
           XOR
-- 1375496790
 ref_5.xxxxxxxx) 
      or (ref_9.student_id2 >
-- 1089763596
 ref_6.ttt) then 12 else 12 end
     as c3, 
  ref_3.student_id2 as c4, 
  ref_11.student_id as c5, 
  ref_1.student_id2 as c6, 
  ref_3.student_id3 as c7, 
  ref_0.student_id4 as c8, 
  case when (ref_9.student_id2 ^
-- 1215817075
 ref_5.xxxxxxxx) 
      or (ref_6.xxxxxxxx ^
-- 493379753
 ref_6.ttt) then ref_13.student_id2 else ref_13.student_id2 end
     as c9
from 
  students3 as ref_0
      inner join students as ref_1
      on (ref_0.ttt !=
-- 1312569518
 ref_1.student_id)
    left join students3 as ref_2
                inner join students as ref_3
                on (ref_2.xxxxxxxx &&
-- 291660503
 ref_2.ttt)
              inner join students3 as ref_4
              on (ref_2.xxxxxxxx = ref_4.xxxxxxxx )
            inner join students3 as ref_5
            on (ref_4.ttt ^
-- 1221117890
 ref_2.ttt)
          inner join students3 as ref_6
                left join students as ref_7
                on (ref_6.ttt is NULL)
              left join students as ref_8
                inner join students as ref_9
                on ((1=1))
              on (((ref_6.ttt /
-- 820660735
 ref_6.ttt) 
                    or (ref_6.ttt MOD
-- 2144167240
 ref_9.student_id)) 
                  and ((ref_6.ttt >=
-- 762304962
 ref_6.xxxxxxxx) 
                    and (EXISTS (
                      select  
                          ref_8.student_id3 as c0, 
                          ref_10.xxxxxxxx as c1, 
                          ref_6.ttt as c2, 
                          ref_6.student_id4 as c3, 
                          (select xxxxxxxx from students3)
                             as c4, 
                          ref_9.student_id2 as c5, 
                          24 as c6, 
                          ref_9.student_id2 as c7
                        from 
                          students3 as ref_10
                        where (1=1)))))
            right join students as ref_11
            on (ref_9.student_id2 = ref_11.student_id )
          on (ref_2.xxxxxxxx !=
-- 1999112340
 ref_3.student_id3)
        inner join students as ref_12
        on (ref_6.student_id4 = ref_12.student_id )
      right join students as ref_13
      on (ref_5.xxxxxxxx |
-- 1116194002
 VALUES
-- 205433364
(
            ref_6.xxxxxxxx))
    on ((select xxxxxxxx from students3)
           OR
-- 1053479870
 ref_0.xxxxxxxx)
where ref_2.xxxxxxxx <=
-- 674206062
 ref_2.xxxxxxxx