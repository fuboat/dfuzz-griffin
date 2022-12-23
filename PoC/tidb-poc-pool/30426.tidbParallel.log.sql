select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c2 as c2, 
  67 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  32 as c6, 
  subq_0.c2 as c7, 
  coalesce(86,
    subq_0.c0) as c8, 
  coalesce(subq_0.c2,
    subq_0.c1) as c9
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_1.student_id2 as c1, 
        ref_0.student_id as c2
      from 
        students as ref_0
          right join students as ref_1
            right join students as ref_2
            on ((null AND
-- 425245975
 null) 
                or (null >=
-- 1034514500
 ref_2.student_id))
          on (85 &
-- 752392754
 ref_1.student_id)
      where EXISTS (
        select  
            ref_4.student_id3 as c0, 
            ref_4.student_id2 as c1, 
            ref_4.student_id2 as c2, 
            ref_3.xxxxxxxx as c3, 
            (select student_id4 from students3)
               as c4, 
            ref_4.student_id3 as c5, 
            ref_3.student_id4 as c6, 
            ref_0.student_id as c7, 
            ref_1.student_id3 as c8, 
            ref_0.student_id2 as c9, 
            ref_4.student_id3 as c10, 
            ref_4.student_id as c11
          from 
            students3 as ref_3
              inner join students as ref_4
                inner join students as ref_5
                on (((((select ttt from students3)
                             OR
-- 1314218593
 ref_0.student_id2) 
                        or ((ref_1.student_id2 >
-- 2114937732
 null) 
                          and (((1<>1)) 
                            or ((null %
-- 1131176229
 ref_1.student_id) 
                              and ((select xxxxxxxx from students3)
                                   *
-- 438792350
 null))))) 
                      or (ref_1.student_id2 |
-- 1543324176
 null)) 
                    or ((select ttt from students3)
                         <>
-- 1662739668
 (select xxxxxxxx from students3)
                        ))
              on ((ref_3.ttt >
-- 1896306640
 ref_3.ttt) 
                  or (85 &&
-- 1633108117
 ref_3.student_id4))
          where ref_0.student_id XOR
-- 2039723618
 ref_3.xxxxxxxx)) as subq_0
where coalesce(case when (1<>1) then null else null end
      ,
    VALUES
-- 146266066
(
      subq_0.c0)) OR
-- 1857756970
 floor
-- 1914711381
(
    subq_0.c1)