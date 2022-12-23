select  
  subq_0.c1 as c0
from 
  (select  
        ref_4.xxxxxxxx as c0, 
        ref_1.student_id4 as c1
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_1.ttt is NULL)
          left join students as ref_2
            right join students as ref_3
              inner join students3 as ref_4
              on (ref_3.student_id = ref_4.student_id4 )
            on (ref_4.xxxxxxxx %
-- 249499286
 ref_4.xxxxxxxx)
          on (ref_2.student_id is NULL)
      where ((ref_1.ttt MOD
-- 398786299
 ref_4.xxxxxxxx) 
          or ((EXISTS (
              select  
                  ref_5.student_id as c0, 
                  ref_1.student_id4 as c1, 
                  ref_0.student_id2 as c2, 
                  ref_3.student_id3 as c3, 
                  ref_3.student_id2 as c4, 
                  (select student_id2 from students)
                     as c5, 
                  (select student_id2 from students)
                     as c6, 
                  ref_3.student_id2 as c7, 
                  ref_0.student_id as c8, 
                  ref_2.student_id as c9, 
                  ref_3.student_id as c10, 
                  (select ttt from students3)
                     as c11, 
                  ref_0.student_id as c12, 
                  ref_0.student_id3 as c13, 
                  ref_1.xxxxxxxx as c14, 
                  ref_3.student_id2 as c15, 
                  ref_1.ttt as c16, 
                  ref_4.student_id4 as c17, 
                  ref_4.xxxxxxxx as c18
                from 
                  students as ref_5
                where (((1<>1)) 
                    or (ref_1.xxxxxxxx MOD
-- 1132815381
 ref_5.student_id2)) 
                  or ((1=1)))) 
            or (ref_0.student_id2 /
-- 710437044
 ref_4.ttt))) 
        or (ref_4.ttt <
-- 1989376720
 ref_0.student_id2)) as subq_0
where subq_0.c0 =
-- 944614558
 VALUES
-- 869071896
(
    subq_0.c1)