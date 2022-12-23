select  
  ref_9.student_id3 as c0
from 
  students as ref_0
      inner join students as ref_1
        inner join (select  
                ref_2.ttt as c0, 
                ref_2.student_id4 as c1, 
                ref_2.ttt as c2, 
                ref_2.ttt as c3, 
                ref_2.xxxxxxxx as c4, 
                ref_2.xxxxxxxx as c5, 
                ref_2.ttt as c6, 
                ref_2.xxxxxxxx as c7, 
                ref_2.ttt as c8, 
                ref_2.xxxxxxxx as c9, 
                ref_2.xxxxxxxx as c10, 
                ref_2.student_id4 as c11, 
                ref_2.xxxxxxxx as c12, 
                ref_2.ttt as c13
              from 
                students3 as ref_2
              where (1<>1)) as subq_0
          right join students as ref_3
              inner join students as ref_4
              on (ref_3.student_id = ref_4.student_id )
            inner join students as ref_5
            on (ref_3.student_id = ref_5.student_id )
          on ((((1<>1)) 
                or (ref_4.student_id2 is not NULL)) 
              and (79 is not NULL))
        on ((1=1))
      on (EXISTS (
          select  
              ref_3.student_id as c0, 
              ref_6.student_id3 as c1, 
              ref_1.student_id3 as c2, 
              ref_4.student_id as c3, 
              ref_3.student_id3 as c4, 
              ref_4.student_id3 as c5
            from 
              students as ref_6
            where (1=1)))
    right join students as ref_7
          inner join students3 as ref_8
          on (ref_7.student_id2 |
-- 629582829
 ref_8.ttt)
        inner join students as ref_9
        on (ref_8.student_id4 = ref_9.student_id )
      inner join (select  
            ref_10.ttt as c0, 
            ref_10.student_id4 as c1, 
            ref_10.xxxxxxxx as c2
          from 
            students3 as ref_10
          where ref_10.ttt >
-- 1136088669
 ref_10.ttt) as subq_1
      on ((((subq_1.c0 |
-- 1051406228
 subq_1.c2) 
              and (subq_1.c0 >
-- 1136088669
 subq_1.c0)) 
            and (ref_8.xxxxxxxx ^
-- 1179695789
 subq_1.c0)) 
          or (subq_1.c2 ^
-- 1179695789
 subq_1.c0))
    on ((ref_9.student_id LIKE
-- 1179581615
 subq_0.c6) 
        or (52 /
-- 2030071351
 ref_5.student_id2))
where VALUES
-- 1115471156
(
    ref_3.student_id3) <=
-- 766349565
 subq_0.c7