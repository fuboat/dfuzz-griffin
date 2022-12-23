select  
  coalesce(ref_0.student_id3,
    subq_0.c2) as c0
from 
  students as ref_0
      inner join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id as c1, 
            ref_2.student_id2 as c2, 
            ref_2.student_id as c3, 
            ref_3.xxxxxxxx as c4, 
            ref_2.student_id3 as c5, 
            92 as c6, 
            ref_1.student_id3 as c7, 
            ref_3.student_id4 as c8
          from 
            students as ref_1
              inner join students as ref_2
                left join students3 as ref_3
                on ((1<>1))
              on (29 is not NULL)
          where 16 is NULL) as subq_0
      on ((1=1))
    right join (select  
          ref_4.student_id4 as c0, 
          ref_4.xxxxxxxx as c1, 
          ref_4.student_id4 as c2
        from 
          students3 as ref_4
        where EXISTS (
          select  
              ref_5.ttt as c0
            from 
              students3 as ref_5
            where ((ref_5.student_id4 is NULL) 
                or (ref_4.xxxxxxxx is not NULL)) 
              or (ref_4.xxxxxxxx =
-- 1394533748
 98))) as subq_1
    on (ref_0.student_id3 = subq_1.c0 )
where case when ((1<>1)) 
      and (subq_0.c4 *
-- 184311108
 (select ttt from students3)
          ) then (select ttt from students3)
       else (select ttt from students3)
       end
     ||
-- 932884083
 VALUES
-- 1384525171
(
    subq_0.c1)