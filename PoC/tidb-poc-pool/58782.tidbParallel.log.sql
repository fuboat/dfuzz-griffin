select  
  ref_2.student_id2 as c0, 
  ref_2.student_id2 as c1, 
  ref_2.student_id as c2, 
  ref_2.student_id3 as c3, 
  (select xxxxxxxx from students3)
     as c4, 
  (select xxxxxxxx from students3)
     as c5
from 
  (select  
          52 as c0, 
          ref_0.ttt as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3, 
          case when (1=1) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c4, 
          ref_0.xxxxxxxx as c5, 
          ref_0.ttt as c6, 
          ref_0.student_id4 as c7, 
          ref_0.ttt as c8, 
          ref_0.xxxxxxxx as c9, 
          ref_0.ttt as c10, 
          ref_0.ttt as c11, 
          ref_0.ttt as c12, 
          ref_0.xxxxxxxx as c13, 
          ref_0.xxxxxxxx as c14, 
          ref_0.xxxxxxxx as c15
        from 
          students3 as ref_0
        where EXISTS (
          select  
              ref_1.student_id4 as c0, 
              ref_1.xxxxxxxx as c1, 
              ref_1.xxxxxxxx as c2, 
              ref_0.ttt as c3, 
              ref_1.student_id4 as c4, 
              ref_0.xxxxxxxx as c5, 
              ref_0.ttt as c6, 
              ref_0.xxxxxxxx as c7
            from 
              students3 as ref_1
            where ref_0.ttt =
-- 1070575321
 ref_0.ttt)) as subq_0
    left join students as ref_2
          inner join students as ref_3
          on (ref_2.student_id3 = ref_3.student_id )
        inner join students3 as ref_4
        on (ref_2.student_id = ref_4.student_id4 )
      left join students3 as ref_5
      on (null LIKE
-- 1380171692
 ref_2.student_id3)
    on (subq_0.c13 >
-- 213801961
 ref_5.student_id4)
where (subq_0.c12 <=
-- 1977648522
 case when ((1<>1)) 
        and ((select ttt from students3)
             MOD
-- 1586903190
 subq_0.c3) then subq_0.c14 else subq_0.c14 end
      ) 
  or ((select ttt from students3)
       >=
-- 982936784
 VALUES
-- 917073764
(
      ref_2.student_id2))