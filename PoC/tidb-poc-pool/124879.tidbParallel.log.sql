select  
  subq_1.c5 as c0, 
  subq_2.c0 as c1, 
  subq_2.c0 as c2, 
  subq_1.c3 as c3, 
  subq_4.c0 as c4, 
  subq_4.c0 as c5, 
  subq_1.c6 as c6, 
  subq_4.c0 as c7, 
  subq_0.c13 as c8, 
  subq_1.c3 as c9, 
  subq_4.c1 as c10, 
  subq_4.c1 as c11, 
  subq_0.c7 as c12, 
  subq_0.c12 as c13
from 
  (select  
            ref_0.student_id as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id2 as c5, 
            ref_1.student_id2 as c6, 
            ref_0.student_id3 as c7, 
            ref_0.student_id2 as c8, 
            ref_0.student_id3 as c9, 
            ref_1.student_id3 as c10, 
            ref_1.student_id2 as c11, 
            (select xxxxxxxx from students3)
               as c12, 
            ref_1.student_id3 as c13, 
            ref_0.student_id as c14
          from 
            students as ref_0
              inner join students as ref_1
              on (((ref_0.student_id =
-- 1397128771
 null) 
                    and ((ref_0.student_id2 AND
-- 693640292
 null) 
                      or ((ref_0.student_id &&
-- 763949151
 null) 
                        or ((select xxxxxxxx from students3)
                             =
-- 338993126
 null)))) 
                  and ((select xxxxxxxx from students3)
                       OR
-- 1609388440
 (select ttt from students3)
                      ))
          where ref_0.student_id3 is not NULL) as subq_0
      right join (select  
              ref_2.student_id as c0, 
              ref_2.student_id3 as c1, 
              (select student_id from students)
                 as c2, 
              28 as c3, 
              ref_2.student_id3 as c4, 
              ref_2.student_id2 as c5, 
              ref_2.student_id3 as c6, 
              ref_2.student_id3 as c7, 
              ref_2.student_id as c8
            from 
              students as ref_2
            where (select xxxxxxxx from students3)
                 !=
-- 1052751783
 ref_2.student_id2) as subq_1
        inner join (select  
              ref_3.student_id4 as c0
            from 
              students3 as ref_3
            where ref_3.student_id4 &
-- 716510225
 ref_3.ttt) as subq_2
        on ((select xxxxxxxx from students3)
               ||
-- 613890976
 subq_1.c4)
      on (subq_1.c3 is not NULL)
    inner join (select  
          subq_3.c10 as c0, 
          subq_3.c6 as c1
        from 
          (select  
                ref_4.xxxxxxxx as c0, 
                ref_4.xxxxxxxx as c1, 
                ref_4.xxxxxxxx as c2, 
                ref_4.student_id4 as c3, 
                ref_4.ttt as c4, 
                ref_4.student_id4 as c5, 
                ref_4.ttt as c6, 
                (select student_id3 from students)
                   as c7, 
                ref_4.xxxxxxxx as c8, 
                ref_4.student_id4 as c9, 
                ref_4.xxxxxxxx as c10, 
                ref_4.xxxxxxxx as c11, 
                ref_4.xxxxxxxx as c12, 
                ref_4.ttt as c13, 
                ref_4.xxxxxxxx as c14, 
                ref_4.student_id4 as c15
              from 
                students3 as ref_4
              where (ref_4.xxxxxxxx >
-- 2129736077
 ref_4.ttt) 
                and ((1=1))) as subq_3
        where subq_3.c15 <
-- 1522008328
 subq_3.c7) as subq_4
    on (subq_1.c3 is not NULL)
where subq_0.c12 ^
-- 196233429
 case when VALUES
-- 1336236261
(
        subq_4.c1) &&
-- 763949151
 subq_4.c1 then subq_4.c1 else subq_4.c1 end
    