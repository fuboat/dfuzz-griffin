select  
  ref_1.ttt as c0, 
  ref_1.ttt as c1, 
  subq_0.c10 as c2, 
  ref_1.ttt as c3, 
  (select student_id3 from students)
     as c4, 
  TO_SECONDS
-- 1453140893
(
    AES_ENCRYPT
-- 675954703
(
      subq_0.c5,
      ref_1.ttt)) as c5, 
  ref_1.ttt as c6, 
  (select student_id3 from students)
     as c7, 
  (select student_id2 from students)
     as c8, 
  subq_0.c2 as c9
from 
  (select  
          case when ref_0.student_id4 |
-- 1225775263
 ref_0.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c0, 
          ref_0.student_id4 as c1, 
          ref_0.student_id4 as c2, 
          ref_0.ttt as c3, 
          ref_0.xxxxxxxx as c4, 
          (select xxxxxxxx from students3)
             as c5, 
          ref_0.student_id4 as c6, 
          ref_0.xxxxxxxx as c7, 
          ref_0.student_id4 as c8, 
          ref_0.student_id4 as c9, 
          ref_0.ttt as c10
        from 
          students3 as ref_0
        where ref_0.student_id4 !=
-- 1140563131
 ref_0.student_id4) as subq_0
    right join students3 as ref_1
    on (subq_0.c2 = ref_1.student_id4 )
where nullif(JSON_QUOTE
-- 2119017350
(
      case when ref_1.student_id4 ^
-- 398786299
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
        ),
    19) *
-- 2093188721
 subq_0.c9