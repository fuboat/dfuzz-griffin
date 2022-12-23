select  
  subq_0.c13 as c0, 
  (select xxxxxxxx from students3)
     as c1, 
  subq_0.c2 as c2, 
  subq_0.c3 as c3, 
  (select student_id2 from students)
     as c4, 
  subq_0.c3 as c5, 
  49 as c6, 
  subq_0.c7 as c7, 
  subq_0.c3 as c8, 
  coalesce(subq_0.c1,
    coalesce(subq_0.c1,
      case when (subq_0.c0 is NULL) 
          or (subq_0.c0 !=
-- 379783181
 subq_0.c6) then subq_0.c10 else subq_0.c10 end
        )) as c9, 
  subq_0.c2 as c10, 
  subq_0.c12 as c11, 
  subq_0.c12 as c12, 
  subq_0.c6 as c13, 
  subq_0.c0 as c14, 
  88 as c15, 
  subq_0.c9 as c16, 
  subq_0.c1 as c17, 
  subq_0.c4 as c18, 
  subq_0.c12 as c19, 
  subq_0.c11 as c20, 
  28 as c21, 
  subq_0.c13 as c22, 
  subq_0.c13 as c23, 
  subq_0.c11 as c24
from 
  (select  
        ref_4.student_id2 as c0, 
        ref_4.student_id3 as c1, 
        ref_2.ttt as c2, 
        ref_3.student_id as c3, 
        ref_2.student_id4 as c4, 
        ceil
-- 702544601
(
          ref_2.xxxxxxxx) as c5, 
        ref_2.ttt as c6, 
        ref_1.student_id as c7, 
        ref_0.student_id3 as c8, 
        ref_1.student_id3 as c9, 
        ref_0.student_id as c10, 
        ref_0.student_id as c11, 
        73 as c12, 
        ABS
-- 108133688
(
          (select ttt from students3)
            ) as c13, 
        ref_3.student_id as c14
      from 
        students as ref_0
            inner join students as ref_1
                right join students3 as ref_2
                on (((1=1)) 
                    and ((ref_2.student_id4 =
-- 19399894
 ref_2.ttt) 
                      or ((1<>1))))
              right join students as ref_3
              on (ref_1.student_id3 = ref_3.student_id )
            on (ref_2.xxxxxxxx LIKE
-- 1555557014
 ref_2.ttt)
          inner join students as ref_4
          on ((1=1))
      where ref_2.xxxxxxxx <
-- 1989510815
 ref_2.ttt) as subq_0
where ((1=1)) 
  or ((subq_0.c10 >=
-- 1751794658
 subq_0.c5) 
    or (VALUES
-- 1616585254
(
        subq_0.c5) %
-- 1183912047
 case when subq_0.c6 =
-- 1597130004
 subq_0.c2 then null else null end
        ))