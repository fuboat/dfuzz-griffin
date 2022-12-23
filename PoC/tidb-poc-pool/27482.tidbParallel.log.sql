select  
  subq_0.c12 as c0, 
  subq_1.c2 as c1
from 
  (select  
            (select ttt from students3)
               as c0, 
            ref_1.student_id as c1, 
            ref_0.ttt as c2, 
            ref_0.student_id4 as c3, 
            ref_1.student_id3 as c4, 
            ref_1.student_id2 as c5, 
            ref_0.ttt as c6, 
            ref_1.student_id3 as c7, 
            ref_0.xxxxxxxx as c8, 
            ref_1.student_id3 as c9, 
            56 as c10, 
            ref_1.student_id2 as c11, 
            ref_0.ttt as c12, 
            ref_1.student_id3 as c13, 
            ref_0.student_id4 as c14, 
            ref_1.student_id2 as c15
          from 
            students3 as ref_0
                inner join students as ref_1
                on ((1<>1))
              inner join students as ref_2
              on (ref_0.xxxxxxxx <=
-- 208218980
 ref_0.xxxxxxxx)
          where ref_0.ttt &&
-- 1196986752
 ref_2.student_id) as subq_0
      left join (select  
            ref_3.ttt as c0, 
            ref_3.student_id4 as c1, 
            ref_3.student_id4 as c2, 
            ref_3.ttt as c3, 
            80 as c4, 
            ref_3.ttt as c5, 
            ref_3.student_id4 as c6, 
            ref_3.student_id4 as c7, 
            ref_3.xxxxxxxx as c8, 
            ref_3.student_id4 as c9
          from 
            students3 as ref_3
          where ref_3.ttt <
-- 2004627902
 null) as subq_1
      on (subq_0.c4 = subq_1.c1 )
    inner join students3 as ref_4
    on (ref_4.xxxxxxxx is not NULL)
where subq_1.c8 <
-- 945002884
 case when subq_0.c9 &
-- 472112824
 VALUES
-- 1029927772
(
        subq_1.c0) then subq_1.c8 else subq_1.c8 end
    