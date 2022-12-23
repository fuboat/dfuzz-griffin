select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  47 as c3
from 
  (select  
        ref_5.student_id3 as c0, 
        ref_3.student_id3 as c1, 
        ref_5.student_id2 as c2, 
        ref_5.student_id3 as c3
      from 
        students as ref_0
            left join students as ref_1
            on ((null !=
-- 1315634022
 (select xxxxxxxx from students3)
                    ) 
                or (ref_1.student_id2 is NULL))
          inner join students as ref_2
                inner join students as ref_3
                on ((ref_3.student_id2 <=
-- 1143408282
 (select xxxxxxxx from students3)
                        ) 
                    or (null %
-- 1656478042
 ref_3.student_id3))
              left join students3 as ref_4
              on (ref_2.student_id3 = ref_4.student_id4 )
            inner join students as ref_5
            on ((1=1))
          on (ref_5.student_id *
-- 439493451
 ref_0.student_id)
      where ref_2.student_id2 MOD
-- 1081174232
 ref_4.ttt) as subq_0
where (nullif(null,
      case when null %
-- 1914544919
 case when subq_0.c2 ^
-- 452456682
 (select xxxxxxxx from students3)
                 then null else null end
             then null else null end
        ) =
-- 1057467587
 subq_0.c1) 
  and (EXISTS (
    select  
        subq_0.c3 as c0, 
        subq_0.c1 as c1, 
        ref_6.ttt as c2, 
        ref_7.student_id as c3
      from 
        students3 as ref_6
          inner join students as ref_7
          on (ref_7.student_id2 XOR
-- 2137100237
 ref_6.ttt)
      where (case when 53 is not NULL then ref_7.student_id3 else ref_7.student_id3 end
             is not NULL) 
        and (EXISTS (
          select  
              ref_8.ttt as c0, 
              ref_7.student_id as c1, 
              ref_8.xxxxxxxx as c2, 
              ref_8.student_id4 as c3, 
              ref_8.xxxxxxxx as c4, 
              ref_8.ttt as c5, 
              ref_7.student_id3 as c6
            from 
              students3 as ref_8
            where ref_6.ttt *
-- 515530019
 subq_0.c3))))