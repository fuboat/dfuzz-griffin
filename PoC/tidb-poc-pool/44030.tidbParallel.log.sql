select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c4 as c2, 
  subq_0.c1 as c3, 
  subq_0.c1 as c4, 
  case when ((subq_0.c1 ||
-- 1231974323
 subq_0.c3) 
        or (subq_0.c2 <>
-- 146988668
 null)) 
      or (EXISTS (
        select  
            subq_0.c4 as c0, 
            subq_0.c0 as c1, 
            ref_9.student_id4 as c2, 
            subq_0.c3 as c3, 
            subq_0.c0 as c4, 
            ref_9.xxxxxxxx as c5, 
            ref_8.student_id2 as c6, 
            subq_0.c0 as c7, 
            (select student_id from students)
               as c8, 
            ref_9.ttt as c9, 
            ref_9.xxxxxxxx as c10, 
            subq_0.c4 as c11
          from 
            students as ref_8
              inner join students3 as ref_9
              on (ref_9.ttt ^
-- 1292072293
 ref_9.ttt)
          where (1=1))) then subq_0.c1 else subq_0.c1 end
     as c5, 
  subq_0.c0 as c6, 
  case when subq_0.c2 <
-- 2132885249
 subq_0.c2 then 41 else 41 end
     as c7
from 
  (select  
        ref_7.student_id3 as c0, 
        ref_1.student_id4 as c1, 
        ref_5.xxxxxxxx as c2, 
        ref_6.student_id3 as c3, 
        ref_7.student_id2 as c4
      from 
        students3 as ref_0
                inner join students3 as ref_1
                on ((ref_1.xxxxxxxx is NULL) 
                    and (ref_1.student_id4 *
-- 968728872
 ref_1.xxxxxxxx))
              inner join students3 as ref_2
              on (ref_1.student_id4 &
-- 81243750
 50)
            inner join students as ref_3
                inner join students as ref_4
                on ((select ttt from students3)
                       !=
-- 359772234
 null)
              inner join students3 as ref_5
              on ((((ref_5.ttt is not NULL) 
                      or ((1<>1))) 
                    or (((1<>1)) 
                      and ((ref_5.ttt >
-- 888906197
 ref_5.xxxxxxxx) 
                        and ((ref_3.student_id is not NULL) 
                          and ((select ttt from students3)
                               XOR
-- 2082360401
 ref_3.student_id3))))) 
                  and (ref_5.xxxxxxxx /
-- 1846158627
 ref_5.xxxxxxxx))
            on (((ref_2.xxxxxxxx %
-- 1341300260
 ref_0.xxxxxxxx) 
                  or (ref_1.ttt MOD
-- 1543891187
 ref_3.student_id)) 
                or (ref_5.ttt is NULL))
          inner join students as ref_6
            right join students as ref_7
            on (null XOR
-- 527281209
 (select ttt from students3)
                  )
          on (ref_0.xxxxxxxx /
-- 968961127
 ref_1.ttt)
      where case when (1<>1) then ref_2.student_id4 else ref_2.student_id4 end
           XOR
-- 212993805
 ref_5.xxxxxxxx) as subq_0
where (((select ttt from students3)
         LIKE
-- 1119129706
 null) 
    or (subq_0.c2 /
-- 1846158627
 subq_0.c2)) 
  or (GREATEST
-- 654413323
(
      46,
      VALUES
-- 943639044
(
        subq_0.c2)) XOR
-- 1336573917
 nullif(null,
      null))