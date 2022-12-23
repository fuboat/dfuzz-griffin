select  
  ref_3.student_id3 as c0, 
  ref_2.ttt as c1, 
  subq_0.c2 as c2, 
  subq_0.c0 as c3, 
  ref_4.student_id4 as c4, 
  subq_1.c4 as c5, 
  ref_2.xxxxxxxx as c6
from 
  students as ref_0
    right join (select  
            ref_1.student_id4 as c0, 
            ref_1.student_id4 as c1, 
            ref_1.ttt as c2, 
            ref_1.ttt as c3, 
            ref_1.student_id4 as c4, 
            ref_1.xxxxxxxx as c5, 
            (select xxxxxxxx from students3)
               as c6
          from 
            students3 as ref_1
          where ref_1.student_id4 &&
-- 1788335888
 ref_1.student_id4) as subq_0
      left join students3 as ref_2
          right join students as ref_3
                left join students3 as ref_4
                on (ref_3.student_id2 = ref_4.student_id4 )
              right join students as ref_5
              on ((select xxxxxxxx from students3)
                     >=
-- 250799163
 ref_5.student_id)
            inner join students as ref_6
            on ((1<>1))
          on (ref_2.ttt OR
-- 662177809
 ref_6.student_id)
        left join (select  
              ref_7.student_id as c0, 
              ref_7.student_id2 as c1, 
              ref_7.student_id3 as c2, 
              (select student_id3 from students)
                 as c3, 
              ref_7.student_id as c4, 
              ref_7.student_id2 as c5, 
              ref_7.student_id as c6, 
              ref_7.student_id as c7, 
              ref_7.student_id3 as c8, 
              ref_7.student_id2 as c9, 
              ref_7.student_id as c10, 
              ref_7.student_id as c11, 
              ref_7.student_id as c12, 
              ref_7.student_id2 as c13, 
              ref_7.student_id3 as c14
            from 
              students as ref_7
            where (select xxxxxxxx from students3)
                 %
-- 1277744496
 (select ttt from students3)
                ) as subq_1
        on (ref_3.student_id3 = subq_1.c0 )
      on ((select student_id from students)
             is not NULL)
    on ((1=1))
where subq_1.c9 XOR
-- 1897561770
 case when (1<>1) then VALUES
-- 1971861556
(
      ref_4.ttt) else VALUES
-- 1971861556
(
      ref_4.ttt) end
    