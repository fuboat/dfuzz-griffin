select  
  subq_1.c10 as c0, 
  subq_1.c13 as c1, 
  subq_1.c10 as c2, 
  subq_1.c6 as c3, 
  subq_1.c6 as c4, 
  coalesce(subq_1.c11,
    subq_1.c8) as c5, 
  subq_1.c1 as c6, 
  subq_1.c5 as c7, 
  subq_1.c3 as c8, 
  7 as c9, 
  (select student_id from students)
     as c10, 
  subq_1.c11 as c11
from 
  (select  
        ref_4.student_id2 as c0, 
        ref_1.ttt as c1, 
        ref_4.student_id3 as c2, 
        ref_4.student_id2 as c3, 
        ref_2.student_id as c4, 
        ref_2.student_id2 as c5, 
        VALUES
-- 965618096
(
          ref_1.ttt) as c6, 
        subq_0.c1 as c7, 
        ref_1.xxxxxxxx as c8, 
        ref_1.ttt as c9, 
        ref_2.student_id as c10, 
        case when (1<>1) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           as c11, 
        ref_5.student_id as c12, 
        subq_0.c1 as c13, 
        ref_1.student_id4 as c14, 
        ref_2.student_id3 as c15
      from 
        (select  
                ref_0.student_id as c0, 
                ref_0.student_id2 as c1
              from 
                students as ref_0
              where (1<>1)) as subq_0
          right join students3 as ref_1
              left join students as ref_2
              on (((EXISTS (
                      select  
                          ref_3.student_id2 as c0, 
                          ref_3.student_id3 as c1, 
                          ref_3.student_id as c2, 
                          ref_3.student_id as c3, 
                          ref_2.student_id2 as c4, 
                          ref_3.student_id as c5, 
                          ref_1.xxxxxxxx as c6, 
                          ref_2.student_id as c7, 
                          ref_2.student_id as c8, 
                          ref_2.student_id as c9
                        from 
                          students as ref_3
                        where ref_1.ttt &&
-- 1049280148
 (select ttt from students3)
                            )) 
                    or (ref_1.student_id4 =
-- 1989344198
 ref_2.student_id3)) 
                  or ((ref_1.ttt /
-- 1912266717
 ref_1.xxxxxxxx) 
                    or (ref_1.ttt %
-- 697344650
 ref_2.student_id)))
            left join students as ref_4
              right join students as ref_5
              on ((1<>1))
            on (ref_1.ttt ||
-- 1396861354
 ref_1.xxxxxxxx)
          on ((ref_2.student_id is not NULL) 
              or ((select ttt from students3)
                   ||
-- 23698779
 (select student_id4 from students3)
                  ))
      where (ref_1.ttt =
-- 1002934134
 ref_1.student_id4) 
        or (JSON_OBJECT
-- 370802582
(
            (select xxxxxxxx from students3)
              ,
            ref_2.student_id) ^
-- 1983971853
 ref_1.xxxxxxxx)) as subq_1
where case when subq_1.c6 <
-- 852144106
 subq_1.c8 then subq_1.c6 else subq_1.c6 end
     <
-- 852144106
 subq_1.c11