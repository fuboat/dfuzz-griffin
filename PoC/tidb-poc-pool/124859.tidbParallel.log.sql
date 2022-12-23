select  
  (select student_id4 from students3)
     as c0, 
  subq_1.c8 as c1, 
  subq_1.c6 as c2, 
  subq_1.c3 as c3, 
  subq_1.c0 as c4, 
  ref_0.xxxxxxxx as c5, 
  subq_2.c1 as c6
from 
  students3 as ref_0
      right join (select  
              ref_1.student_id3 as c0, 
              ref_1.student_id2 as c1, 
              ref_1.student_id as c2, 
              53 as c3, 
              ref_1.student_id2 as c4, 
              ref_1.student_id as c5, 
              ref_1.student_id3 as c6, 
              ref_1.student_id3 as c7, 
              ref_1.student_id3 as c8
            from 
              students as ref_1
            where ref_1.student_id3 %
-- 137806862
 (select xxxxxxxx from students3)
                ) as subq_0
        right join (select  
              ref_2.student_id4 as c0, 
              ref_2.ttt as c1, 
              ref_2.student_id4 as c2, 
              ref_2.xxxxxxxx as c3, 
              ref_2.ttt as c4, 
              ref_2.ttt as c5, 
              ref_2.xxxxxxxx as c6, 
              ref_2.xxxxxxxx as c7, 
              ref_2.student_id4 as c8, 
              72 as c9, 
              ref_2.ttt as c10, 
              ref_2.student_id4 as c11, 
              ref_2.ttt as c12, 
              ref_2.ttt as c13, 
              ref_2.student_id4 as c14, 
              ref_2.student_id4 as c15, 
              ref_2.ttt as c16, 
              ref_2.student_id4 as c17, 
              ref_2.student_id4 as c18, 
              (select student_id from students)
                 as c19
            from 
              students3 as ref_2
            where (ref_2.ttt >
-- 524688209
 ref_2.student_id4) 
              or ((ref_2.ttt MOD
-- 410409117
 ref_2.ttt) 
                or (ref_2.student_id4 >=
-- 150517567
 ref_2.xxxxxxxx))) as subq_1
        on (subq_1.c16 *
-- 200747796
 subq_1.c3)
      on (subq_1.c9 <
-- 740759355
 subq_1.c3)
    right join (select  
          ref_4.student_id2 as c0, 
          ref_5.student_id2 as c1
        from 
          students3 as ref_3
            left join students as ref_4
              inner join students as ref_5
              on (ref_4.student_id = ref_5.student_id )
            on (ref_3.student_id4 = ref_4.student_id )
        where ref_4.student_id3 is NULL) as subq_2
    on (subq_1.c5 ^
-- 1858504292
 subq_1.c17)
where subq_1.c7 ||
-- 1269400346
 VALUES
-- 1118520168
(
    subq_1.c10)