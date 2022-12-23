select  
  (select student_id from students)
     as c0, 
  ref_7.xxxxxxxx as c1, 
  ref_7.xxxxxxxx as c2, 
  ref_3.student_id2 as c3, 
  ref_2.student_id as c4, 
  ref_0.student_id2 as c5, 
  ref_2.student_id3 as c6, 
  (select student_id from students)
     as c7, 
  ref_6.student_id4 as c8, 
  ref_0.student_id as c9, 
  ref_0.student_id3 as c10
from 
  students as ref_0
          left join students3 as ref_1
          on (ref_1.ttt <=
-- 177459948
 ref_0.student_id)
        inner join students as ref_2
          inner join students as ref_3
          on (ref_2.student_id3 <=
-- 687579920
 ref_3.student_id)
        on (ref_1.ttt MOD
-- 1368676368
 ref_1.student_id4)
      right join (select  
            ref_4.xxxxxxxx as c0
          from 
            students3 as ref_4
          where ref_4.xxxxxxxx XOR
-- 998597238
 ref_4.xxxxxxxx) as subq_0
      on (ref_3.student_id <=
-- 146988668
 subq_0.c0)
    right join (select  
              ref_5.student_id4 as c0, 
              ref_5.student_id4 as c1, 
              ref_5.ttt as c2, 
              ref_5.ttt as c3, 
              ref_5.xxxxxxxx as c4
            from 
              students3 as ref_5
            where (ref_5.xxxxxxxx |
-- 760207767
 ref_5.xxxxxxxx) 
              or (ref_5.xxxxxxxx is not NULL)) as subq_1
        left join students3 as ref_6
        on ((1<>1))
      inner join students3 as ref_7
      on ((ref_7.student_id4 is NULL) 
          and ((subq_1.c4 ^
-- 1799906078
 ref_6.student_id4) 
            or (subq_1.c4 &&
-- 674087531
 subq_1.c0)))
    on (ref_1.student_id4 = ref_6.student_id4 )
where (case when ref_2.student_id &
-- 201412843
 (select ttt from students3)
           then rtrim
-- 278545647
(
        subq_0.c0) else rtrim
-- 278545647
(
        subq_0.c0) end
       /
-- 614650272
 VALUES
-- 1894924677
(
      subq_1.c2)) 
  and ((ref_3.student_id is not NULL) 
    and ((select student_id from students)
         =
-- 1855536242
 subq_1.c3))