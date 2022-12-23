select  
  ref_2.ttt as c0, 
  subq_0.c9 as c1, 
  ref_3.ttt as c2, 
  (select xxxxxxxx from students3)
     as c3
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.ttt as c3, 
          ref_0.xxxxxxxx as c4, 
          case when ref_0.student_id4 =
-- 865713968
 ref_0.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c5, 
          ref_0.student_id4 as c6, 
          ref_0.ttt as c7, 
          ref_0.ttt as c8, 
          ref_0.xxxxxxxx as c9, 
          ref_0.student_id4 as c10, 
          ref_0.ttt as c11
        from 
          students3 as ref_0
        where ref_0.ttt <
-- 782433444
 ref_0.xxxxxxxx) as subq_0
    inner join students as ref_1
        left join students3 as ref_2
          left join students3 as ref_3
          on ((1=1))
        on (ref_1.student_id OR
-- 1720065891
 ref_2.ttt)
      left join (select  
            ref_4.student_id2 as c0, 
            ref_4.student_id as c1
          from 
            students as ref_4
          where (select xxxxxxxx from students3)
               <
-- 663114934
 (select ttt from students3)
              ) as subq_1
      on (ref_3.ttt *
-- 329711190
 ref_3.ttt)
    on (subq_0.c11 &
-- 734899758
 ref_2.ttt)
where SHA2
-- 217506625
(
    ref_1.student_id3,
    ref_1.student_id3) ||
-- 214837886
 VALUES
-- 561863538
(
    subq_0.c0)