select  
  ref_4.student_id2 as c0, 
  24 as c1, 
  ref_5.xxxxxxxx as c2, 
  ref_6.student_id3 as c3, 
  subq_2.c2 as c4, 
  ref_3.ttt as c5, 
  (select student_id2 from students)
     as c6, 
  ref_5.xxxxxxxx as c7, 
  78 as c8, 
  (select xxxxxxxx from students3)
     as c9, 
  ref_13.ttt as c10, 
  ref_4.student_id3 as c11
from 
  students3 as ref_0
            left join students as ref_1
            on (ref_0.student_id4 = ref_1.student_id )
          inner join (select  
                ref_2.student_id4 as c0, 
                19 as c1, 
                ref_2.student_id4 as c2, 
                ref_2.ttt as c3, 
                ref_2.student_id4 as c4, 
                ref_2.xxxxxxxx as c5, 
                ref_2.ttt as c6
              from 
                students3 as ref_2
              where ref_2.xxxxxxxx <
-- 1529195746
 18) as subq_0
          on (subq_0.c5 OR
-- 1025125849
 ref_1.student_id)
        inner join students3 as ref_3
          left join students as ref_4
            inner join students3 as ref_5
                left join students as ref_6
                on (ref_5.student_id4 = ref_6.student_id )
              inner join students3 as ref_7
              on (ref_7.xxxxxxxx XOR
-- 1204275569
 ref_6.student_id3)
            on (ref_4.student_id2 is not NULL)
          on (ref_3.ttt LIKE
-- 328298285
 (select xxxxxxxx from students3)
                )
        on (ref_0.ttt <=
-- 745425661
 ref_5.ttt)
      left join (select  
            ref_8.student_id as c0, 
            ref_8.student_id3 as c1, 
            ref_9.xxxxxxxx as c2, 
            ref_9.ttt as c3, 
            ref_8.student_id2 as c4, 
            ref_9.ttt as c5, 
            ref_9.student_id4 as c6, 
            ref_8.student_id as c7, 
            ref_8.student_id as c8, 
            ref_8.student_id2 as c9, 
            ref_8.student_id as c10, 
            ref_8.student_id3 as c11, 
            ref_9.student_id4 as c12, 
            ref_8.student_id3 as c13, 
            ref_9.ttt as c14, 
            ref_9.xxxxxxxx as c15, 
            ref_9.xxxxxxxx as c16, 
            ref_9.ttt as c17, 
            ref_8.student_id2 as c18, 
            ref_9.student_id4 as c19, 
            ref_9.ttt as c20
          from 
            students as ref_8
              right join students3 as ref_9
              on ((ref_9.ttt &&
-- 959997301
 ref_8.student_id2) 
                  or (ref_9.ttt <>
-- 1642548899
 ref_9.ttt))
          where ref_8.student_id &
-- 752392754
 ref_9.student_id4) as subq_1
      on ((subq_1.c3 XOR
-- 1930772757
 subq_0.c5) 
          and (((select student_id from students)
                 !=
-- 35005211
 ref_0.xxxxxxxx) 
            or ((1=1))))
    inner join students as ref_10
      right join (select  
              69 as c0, 
              ref_11.student_id4 as c1, 
              ref_11.xxxxxxxx as c2
            from 
              students3 as ref_11
            where (1=1)) as subq_2
        right join students3 as ref_12
          left join students3 as ref_13
          on (ref_13.xxxxxxxx >=
-- 1034514500
 ref_12.ttt)
        on (ref_13.ttt =
-- 1797073940
 subq_2.c2)
      on (ref_10.student_id = ref_13.student_id4 )
    on (ref_0.xxxxxxxx = subq_2.c2 )
where INSTR
-- 966618017
(
    VALUES
-- 1851329519
(
      ref_6.student_id2),
    case when ref_6.student_id3 is not NULL then subq_2.c1 else subq_2.c1 end
      ) |
-- 358984857
 subq_1.c2