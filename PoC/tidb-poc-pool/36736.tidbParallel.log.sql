select  
  case when (subq_3.c0 >
-- 292218004
 (select ttt from students3)
          ) 
      and (ref_10.xxxxxxxx =
-- 195740084
 subq_0.c3) then subq_2.c5 else subq_2.c5 end
     as c0, 
  subq_1.c3 as c1
from 
  (select  
          ref_2.ttt as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id as c2, 
          ref_2.ttt as c3
        from 
          students as ref_0
              inner join students3 as ref_1
              on (ref_1.xxxxxxxx |
-- 937558955
 ref_0.student_id3)
            right join students3 as ref_2
            on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
        where (1=1)) as subq_0
    inner join (select  
            ref_3.student_id as c0, 
            ref_5.student_id3 as c1, 
            (select student_id4 from students3)
               as c2, 
            (select student_id4 from students3)
               as c3, 
            ref_5.student_id as c4
          from 
            students as ref_3
              inner join students as ref_4
                left join students as ref_5
                on (ref_4.student_id2 = ref_5.student_id )
              on (null ||
-- 524305153
 ref_5.student_id3)
          where ref_4.student_id2 is not NULL) as subq_1
      inner join (select  
                ref_6.student_id2 as c0, 
                ref_6.student_id3 as c1, 
                ref_6.student_id as c2, 
                ref_6.student_id2 as c3, 
                ref_6.student_id2 as c4, 
                ref_6.student_id as c5
              from 
                students as ref_6
              where EXISTS (
                select  
                    ref_7.student_id as c0, 
                    ref_7.student_id2 as c1
                  from 
                    students as ref_7
                  where ref_6.student_id3 %
-- 149798315
 null)) as subq_2
          right join students as ref_8
          on (subq_2.c5 = ref_8.student_id )
        left join (select  
                ref_9.student_id3 as c0, 
                ref_9.student_id2 as c1
              from 
                students as ref_9
              where (select xxxxxxxx from students3)
                   AND
-- 655858699
 null) as subq_3
          inner join students3 as ref_10
          on (subq_3.c1 = ref_10.student_id4 )
        on (ref_8.student_id2 = ref_10.student_id4 )
      on (subq_1.c4 = ref_8.student_id )
    on (((select ttt from students3)
             OR
-- 1505193512
 ref_10.xxxxxxxx) 
        or (ref_10.ttt AND
-- 1448703729
 ref_10.xxxxxxxx))
where VALUES
-- 1517358825
(
    ref_10.ttt) %
-- 149798315
 case when ref_10.xxxxxxxx !=
-- 336465782
 (select ttt from students3)
         then ref_10.ttt else ref_10.ttt end
    