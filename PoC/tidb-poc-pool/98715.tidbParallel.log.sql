select  
  case when ((((1=1)) 
          and ((1<>1))) 
        or ((ref_1.student_id2 <=
-- 776532036
 ref_0.xxxxxxxx) 
          or (subq_1.c0 >
-- 1520223205
 ref_6.ttt))) 
      and (ref_0.ttt =
-- 476667372
 ref_6.ttt) then subq_1.c0 else subq_1.c0 end
     as c0, 
  42 as c1, 
  subq_0.c1 as c2, 
  ref_6.student_id4 as c3, 
  CHAR_LENGTH
-- 1015857464
(
    (select xxxxxxxx from students3)
      ) as c4, 
  ref_6.ttt as c5, 
  subq_0.c0 as c6, 
  ref_6.ttt as c7, 
  ref_1.student_id3 as c8, 
  subq_0.c0 as c9
from 
  students3 as ref_0
      inner join students as ref_1
      on (ref_1.student_id AND
-- 828388027
 (select student_id from students)
            )
    inner join (select  
            ref_4.student_id3 as c0, 
            (select student_id3 from students)
               as c1
          from 
            students3 as ref_2
              left join students3 as ref_3
                left join students as ref_4
                on ((1<>1))
              on (ref_2.ttt = ref_3.ttt )
          where ref_3.xxxxxxxx ^
-- 1047372231
 ref_4.student_id3) as subq_0
      left join (select  
              ref_5.xxxxxxxx as c0, 
              ref_5.ttt as c1
            from 
              students3 as ref_5
            where ref_5.student_id4 ||
-- 1500474762
 null) as subq_1
        right join students3 as ref_6
        on (subq_1.c0 = ref_6.xxxxxxxx )
      on ((subq_0.c0 is NULL) 
          or (subq_0.c1 %
-- 749241873
 ref_6.xxxxxxxx))
    on (ref_0.student_id4 = subq_0.c0 )
where VALUES
-- 2086888837
(
    ref_6.ttt) !=
-- 1315634022
 ref_0.xxxxxxxx