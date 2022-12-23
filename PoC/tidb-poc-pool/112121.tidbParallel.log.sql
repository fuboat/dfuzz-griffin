select  
  ref_4.xxxxxxxx as c0, 
  subq_2.c3 as c1, 
  subq_2.c2 as c2, 
  subq_2.c0 as c3, 
  subq_1.c2 as c4, 
  ref_1.ttt as c5, 
  ref_4.xxxxxxxx as c6
from 
  (select  
              ref_0.xxxxxxxx as c0, 
              ref_0.ttt as c1, 
              ref_0.student_id4 as c2, 
              ref_0.ttt as c3
            from 
              students3 as ref_0
            where ref_0.xxxxxxxx is NULL) as subq_0
        left join students3 as ref_1
        on (ref_1.ttt OR
-- 1505193512
 null)
      inner join (select  
            (select student_id from students)
               as c0, 
            ref_2.student_id as c1, 
            ref_2.student_id as c2, 
            ref_2.student_id as c3, 
            ref_2.student_id3 as c4, 
            ref_2.student_id2 as c5, 
            ref_2.student_id as c6, 
            ref_2.student_id as c7, 
            ref_2.student_id3 as c8, 
            ref_2.student_id2 as c9, 
            ref_2.student_id3 as c10, 
            ref_2.student_id3 as c11, 
            ref_2.student_id3 as c12
          from 
            students as ref_2
          where (ref_2.student_id3 MOD
-- 1276673168
 ref_2.student_id) 
            and (null XOR
-- 1190668363
 (select xxxxxxxx from students3)
                )) as subq_1
      on (ref_1.xxxxxxxx is NULL)
    right join (select  
            ref_3.ttt as c0, 
            ref_3.student_id4 as c1, 
            ref_3.ttt as c2, 
            ref_3.ttt as c3, 
            ref_3.xxxxxxxx as c4, 
            ref_3.ttt as c5, 
            ref_3.xxxxxxxx as c6, 
            ref_3.xxxxxxxx as c7
          from 
            students3 as ref_3
          where ref_3.student_id4 *
-- 150122846
 ref_3.ttt) as subq_2
      inner join students3 as ref_4
      on (((1=1)) 
          and (10 ||
-- 1909850543
 subq_2.c0))
    on ((1=1))
where case when 42 MOD
-- 696947386
 ref_1.xxxxxxxx then subq_0.c0 else subq_0.c0 end
     XOR
-- 1190668363
 VALUES
-- 103827878
(
    ref_1.ttt)