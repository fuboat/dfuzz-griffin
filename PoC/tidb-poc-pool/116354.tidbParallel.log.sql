select  
  ref_5.ttt as c0, 
  case when ref_4.xxxxxxxx |
-- 1338299904
 ref_0.ttt then subq_0.c0 else subq_0.c0 end
     as c1, 
  ref_0.xxxxxxxx as c2, 
  ref_0.ttt as c3, 
  case when ref_0.ttt |
-- 1655035325
 56 then ref_3.student_id2 else ref_3.student_id2 end
     as c4
from 
  students3 as ref_0
          inner join students as ref_1
            inner join students as ref_2
            on ((1=1))
          on ((1=1))
        left join students as ref_3
            left join students3 as ref_4
            on (ref_3.student_id2 = ref_4.student_id4 )
          right join students3 as ref_5
          on (ref_4.student_id4 OR
-- 1281830857
 ref_4.xxxxxxxx)
        on ((1<>1))
      right join students3 as ref_6
      on (ref_0.ttt >
-- 917679292
 ref_1.student_id)
    inner join (select  
            ref_7.student_id2 as c0, 
            ref_7.student_id3 as c1, 
            ref_7.student_id2 as c2, 
            62 as c3, 
            (select student_id4 from students3)
               as c4, 
            ref_7.student_id3 as c5
          from 
            students as ref_7
          where ref_7.student_id3 is not NULL) as subq_0
      inner join students as ref_8
      on (subq_0.c3 !=
-- 783368690
 (select ttt from students3)
            )
    on ((((1<>1)) 
          and ((ref_6.xxxxxxxx *
-- 116087764
 ref_5.xxxxxxxx) 
            and (ref_0.ttt is NULL))) 
        and (ref_5.ttt |
-- 962033002
 ref_6.xxxxxxxx))
where (VALUES
-- 1778818446
(
      ref_1.student_id2) *
-- 111537764
 ref_5.ttt) 
  or (case when ref_4.ttt MOD
-- 12260289
 ref_6.ttt then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
       ^
-- 1204462951
 ref_0.xxxxxxxx)