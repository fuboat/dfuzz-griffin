select  
  subq_0.c12 as c0
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_2.student_id4 as c2, 
        ref_2.xxxxxxxx as c3, 
        case when ref_1.student_id4 >
-- 328470209
 ref_2.ttt then ref_2.student_id4 else ref_2.student_id4 end
           as c4, 
        ref_2.student_id4 as c5, 
        ref_0.student_id as c6, 
        (select student_id3 from students)
           as c7, 
        ref_1.ttt as c8, 
        ref_2.ttt as c9, 
        ref_0.student_id2 as c10, 
        ref_0.student_id3 as c11, 
        (select student_id2 from students)
           as c12, 
        ref_2.student_id4 as c13
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_1.xxxxxxxx |
-- 1844934008
 ref_1.xxxxxxxx)
          right join students3 as ref_2
          on (ref_1.xxxxxxxx <
-- 1571049917
 14)
      where (VALUES
-- 225513050
(
            ref_1.ttt) AND
-- 1359364247
 ref_1.xxxxxxxx) 
        or ((EXISTS (
            select  
                ref_2.xxxxxxxx as c0, 
                ref_2.ttt as c1, 
                ref_0.student_id2 as c2, 
                ref_3.student_id as c3, 
                ref_0.student_id as c4, 
                (select student_id2 from students)
                   as c5, 
                ref_4.student_id as c6, 
                ref_2.xxxxxxxx as c7, 
                ref_0.student_id as c8
              from 
                students as ref_3
                  inner join students as ref_4
                  on ((ref_4.student_id3 is not NULL) 
                      or ((ref_1.ttt %
-- 282796385
 ref_1.xxxxxxxx) 
                        or ((select student_id4 from students3)
                             <>
-- 1629387908
 ref_2.xxxxxxxx)))
              where (1=1))) 
          and ((ref_2.xxxxxxxx is NULL) 
            and (((((ref_1.ttt AND
-- 2012418362
 ref_1.ttt) 
                    or ((ref_2.ttt OR
-- 1574367745
 ref_0.student_id2) 
                      or ((1=1)))) 
                  and (ref_2.xxxxxxxx ||
-- 653426642
 ref_1.ttt)) 
                or (ref_1.xxxxxxxx OR
-- 1872643733
 ref_0.student_id)) 
              and (ref_1.ttt >=
-- 592841559
 ref_1.xxxxxxxx))))) as subq_0
where case when ((subq_0.c10 *
-- 1217906454
 subq_0.c3) 
        and (subq_0.c6 ^
-- 1762433809
 subq_0.c9)) 
      or (EXISTS (
        select  
            ref_7.student_id as c0, 
            ref_7.student_id as c1, 
            (select student_id3 from students)
               as c2, 
            ref_7.student_id as c3, 
            subq_0.c10 as c4, 
            subq_0.c2 as c5, 
            subq_0.c11 as c6, 
            ref_5.ttt as c7, 
            subq_0.c0 as c8, 
            (select student_id2 from students)
               as c9, 
            subq_0.c10 as c10
          from 
            students3 as ref_5
              right join students as ref_6
                inner join students as ref_7
                on (ref_6.student_id = ref_7.student_id )
              on (ref_5.student_id4 = ref_6.student_id )
          where subq_0.c0 is NULL)) then subq_0.c4 else subq_0.c4 end
     *
-- 1351629795
 subq_0.c2