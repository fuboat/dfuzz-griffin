select  
  ref_6.student_id2 as c0, 
  nullif(ref_7.student_id3,
    SHA2
-- 73070847
(
      (select student_id from students)
        ,
      (select xxxxxxxx from students3)
        )) as c1, 
  case when subq_0.c5 LIKE
-- 1329202900
 ref_10.xxxxxxxx then ref_9.student_id2 else ref_9.student_id2 end
     as c2, 
  ref_5.ttt as c3
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id as c4, 
            ref_0.student_id2 as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id2 as c7
          from 
            students as ref_0
          where null >=
-- 364319529
 ref_0.student_id2) as subq_0
      inner join students3 as ref_1
      on (ref_1.xxxxxxxx <>
-- 1562402336
 ref_1.xxxxxxxx)
    right join students as ref_2
      inner join students3 as ref_3
              left join students3 as ref_4
                inner join students3 as ref_5
                on (ref_4.ttt = ref_5.ttt )
              on (null OR
-- 1541027284
 ref_3.xxxxxxxx)
            right join students as ref_6
            on (ref_5.student_id4 = ref_6.student_id )
          inner join students as ref_7
          on (ref_6.student_id = ref_7.student_id )
        left join students as ref_8
          inner join students as ref_9
            inner join students3 as ref_10
              inner join students as ref_11
              on (ref_11.student_id3 |
-- 606199759
 ref_11.student_id3)
            on (ref_10.xxxxxxxx /
-- 165344818
 ref_10.xxxxxxxx)
          on (ref_8.student_id3 = ref_11.student_id )
        on (ref_4.ttt <>
-- 1501252996
 ref_4.student_id4)
      on ((ref_5.ttt %
-- 1059961393
 ref_3.ttt) 
          or ((ref_2.student_id is NULL) 
            and ((ref_10.xxxxxxxx XOR
-- 1001089438
 ref_5.ttt) 
              and (ref_10.xxxxxxxx ^
-- 1655035325
 ref_3.student_id4))))
    on (ref_5.ttt >=
-- 114723506
 ref_10.student_id4)
where (ref_5.xxxxxxxx is not NULL) 
  or ((VALUES
-- 1001271361
(
        ref_4.xxxxxxxx) >
-- 1520223205
 subq_0.c7) 
    or (ref_9.student_id LIKE
-- 70636429
 ref_7.student_id2))