select  
  case when (subq_0.c7 <>
-- 1332379049
 ref_3.ttt) 
      or (((select student_id from students)
             %
-- 886650649
 ref_3.ttt) 
        or ((select xxxxxxxx from students3)
             /
-- 1714700287
 subq_0.c21)) then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
     as c0, 
  50 as c1, 
  subq_0.c22 as c2, 
  ref_3.xxxxxxxx as c3
from 
  (select  
          ref_2.student_id3 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id3 as c2, 
          ref_2.student_id3 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_2.student_id3 as c6, 
          ref_0.student_id2 as c7, 
          ref_1.student_id2 as c8, 
          ref_2.student_id2 as c9, 
          ref_2.student_id3 as c10, 
          ref_0.student_id3 as c11, 
          ref_0.student_id3 as c12, 
          ref_2.student_id2 as c13, 
          ref_2.student_id2 as c14, 
          10 as c15, 
          ref_1.student_id2 as c16, 
          ref_0.student_id3 as c17, 
          ref_2.student_id2 as c18, 
          ref_0.student_id3 as c19, 
          ref_2.student_id as c20, 
          SUBDATE
-- 1985625012
(
            (select xxxxxxxx from students3)
              ,
            null) as c21, 
          ref_2.student_id as c22, 
          ref_0.student_id2 as c23, 
          ref_2.student_id3 as c24, 
          ref_2.student_id2 as c25
        from 
          students as ref_0
            left join students as ref_1
              right join students as ref_2
              on (ref_1.student_id = ref_2.student_id )
            on (null <=
-- 189437025
 (select student_id4 from students3)
                  )
        where ref_1.student_id2 <>
-- 1332379049
 AES_ENCRYPT
-- 1474803767
(
            (select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              )) as subq_0
    left join students3 as ref_3
    on ((1<>1))
where ref_3.ttt >=
-- 391006578
 case when VALUES
-- 1197437049
(
        ref_3.ttt) <=
-- 202605769
 ref_3.xxxxxxxx then subq_0.c4 else subq_0.c4 end
    