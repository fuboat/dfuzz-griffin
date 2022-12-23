select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_0.student_id4 as c0
      from 
        students3 as ref_0
      where EXISTS (
        select  
            ref_3.student_id3 as c0, 
            ref_2.student_id2 as c1, 
            ref_2.student_id3 as c2, 
            ref_2.student_id as c3, 
            ref_3.student_id as c4, 
            ref_0.student_id4 as c5, 
            ref_0.ttt as c6
          from 
            students3 as ref_1
                left join students as ref_2
                on ((((ref_1.student_id4 is NULL) 
                        or ((ref_0.xxxxxxxx |
-- 409544918
 ref_0.xxxxxxxx) 
                          or ((1=1)))) 
                      or (ref_1.xxxxxxxx <
-- 87755422
 ref_1.xxxxxxxx)) 
                    and ((ref_2.student_id2 >=
-- 1129033333
 ref_2.student_id) 
                      and (ref_2.student_id3 is NULL)))
              inner join students as ref_3
              on (ref_2.student_id3 = ref_3.student_id )
          where ((select xxxxxxxx from students3)
                 *
-- 269441500
 ref_0.ttt) 
            or (ref_2.student_id %
-- 149798315
 ref_1.ttt))) as subq_0
where EXISTS (
  select  
      subq_0.c0 as c0, 
      subq_0.c0 as c1, 
      case when (select ttt from students3)
             <
-- 680466996
 null then ref_4.student_id3 else ref_4.student_id3 end
         as c2
    from 
      students as ref_4
        left join students as ref_5
        on (((null ^
-- 1968217462
 (select ttt from students3)
                  ) 
              or ((select xxxxxxxx from students3)
                   ^
-- 786039021
 null)) 
            or (ref_4.student_id3 <
-- 243268139
 (select ttt from students3)
                ))
    where ref_5.student_id3 LIKE
-- 1472576335
 VALUES
-- 6555366
(
        ref_4.student_id3))