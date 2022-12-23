select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_3.student_id2 as c1
      from 
        students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id ^
-- 1336092622
 ref_0.student_id3)
          inner join students3 as ref_2
              left join students as ref_3
                right join students3 as ref_4
                on (ref_4.ttt AND
-- 484238046
 ref_3.student_id)
              on ((ref_2.xxxxxxxx is NULL) 
                  or ((ref_2.ttt <>
-- 407487131
 (select ttt from students3)
                        ) 
                    or ((1=1))))
            right join students3 as ref_5
            on (ref_3.student_id = ref_5.student_id4 )
          on (ref_0.student_id is NULL)
      where EXISTS (
        select  
            ref_7.student_id2 as c0, 
            ref_2.ttt as c1, 
            ref_3.student_id2 as c2, 
            ref_2.ttt as c3, 
            ref_7.student_id as c4, 
            ref_7.student_id2 as c5, 
            ref_2.ttt as c6, 
            ref_7.student_id as c7, 
            51 as c8
          from 
            students3 as ref_6
              inner join students as ref_7
              on ((1<>1))
          where ref_7.student_id3 OR
-- 1386418627
 ref_4.xxxxxxxx)) as subq_0
where (select xxxxxxxx from students3)
     <
-- 968338082
 case when case when subq_0.c0 is NULL then (select ttt from students3)
           else (select ttt from students3)
           end
         >=
-- 1017679567
 (select student_id from students)
         then case when subq_0.c0 ||
-- 74552805
 nullif(VALUES
-- 311524657
(
            subq_0.c1),
          null) then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when subq_0.c0 ||
-- 74552805
 nullif(VALUES
-- 311524657
(
            subq_0.c1),
          null) then (select ttt from students3)
         else (select ttt from students3)
         end
       end
    