select  
  subq_1.c5 as c0, 
  case when (select ttt from students3)
         !=
-- 138833581
 case when subq_1.c1 >
-- 1410132876
 subq_1.c2 then null else null end
         then subq_1.c3 else subq_1.c3 end
     as c1, 
  subq_1.c5 as c2, 
  subq_1.c4 as c3
from 
  (select  
        case when EXISTS (
            select  
                98 as c0
              from 
                students3 as ref_4
              where subq_0.c6 is NULL) then 14 else 14 end
           as c0, 
        (select xxxxxxxx from students3)
           as c1, 
        ref_2.student_id as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_2.student_id3 as c4, 
        ref_2.student_id2 as c5
      from 
        (select  
                ref_0.ttt as c0, 
                ref_0.student_id4 as c1, 
                ref_0.ttt as c2, 
                ref_0.ttt as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.xxxxxxxx as c5, 
                (select student_id from students)
                   as c6, 
                ref_0.student_id4 as c7, 
                (select student_id3 from students)
                   as c8, 
                ref_0.ttt as c9, 
                ref_0.student_id4 as c10, 
                ref_0.ttt as c11, 
                ref_0.ttt as c12, 
                ref_0.student_id4 as c13, 
                ref_0.xxxxxxxx as c14, 
                ref_0.ttt as c15, 
                ref_0.student_id4 as c16, 
                ref_0.ttt as c17, 
                ref_0.student_id4 as c18, 
                ref_0.student_id4 as c19, 
                ref_0.student_id4 as c20, 
                ref_0.ttt as c21, 
                ref_0.student_id4 as c22, 
                ref_0.ttt as c23, 
                ref_0.ttt as c24, 
                ref_0.ttt as c25, 
                ref_0.xxxxxxxx as c26, 
                ref_0.ttt as c27, 
                ref_0.student_id4 as c28, 
                ref_0.student_id4 as c29
              from 
                students3 as ref_0
              where ref_0.ttt >=
-- 153843930
 ref_0.ttt) as subq_0
          left join students3 as ref_1
            left join students as ref_2
              inner join students as ref_3
              on (ref_2.student_id2 &
-- 342096914
 null)
            on ((1=1))
          on ((subq_0.c0 AND
-- 434531447
 subq_0.c28) 
              or (subq_0.c6 !=
-- 1923496095
 subq_0.c14))
      where subq_0.c5 &
-- 1564683797
 subq_0.c27) as subq_1
where subq_1.c5 is NULL