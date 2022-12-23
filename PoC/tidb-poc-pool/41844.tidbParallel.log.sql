select  
  nullif(subq_3.c5,
    subq_1.c9) as c0, 
  subq_3.c6 as c1, 
  subq_3.c5 as c2, 
  subq_0.c0 as c3, 
  ref_6.student_id as c4, 
  (select xxxxxxxx from students3)
     as c5, 
  concat
-- 192499433
(
    subq_3.c8,
    subq_2.c6) as c6, 
  subq_2.c13 as c7
from 
  (select  
          ref_3.student_id3 as c0, 
          ref_1.ttt as c1
        from 
          students3 as ref_0
                right join students3 as ref_1
                on ((ref_0.student_id4 =
-- 1950955939
 (select xxxxxxxx from students3)
                        ) 
                    and (ref_0.xxxxxxxx <>
-- 1943327684
 ref_1.ttt))
              right join students3 as ref_2
              on (null AND
-- 767066249
 ref_0.xxxxxxxx)
            right join students as ref_3
            on (ref_1.student_id4 = ref_3.student_id )
        where ref_1.ttt MOD
-- 12260289
 ref_0.ttt) as subq_0
    right join (select  
            ref_4.xxxxxxxx as c0, 
            ref_4.xxxxxxxx as c1, 
            ref_4.student_id4 as c2, 
            ref_4.xxxxxxxx as c3, 
            ref_4.ttt as c4, 
            ref_4.ttt as c5, 
            ref_4.ttt as c6, 
            ref_4.student_id4 as c7, 
            ref_4.xxxxxxxx as c8, 
            ref_4.student_id4 as c9
          from 
            students3 as ref_4
          where ref_4.ttt =
-- 1057467587
 ref_4.xxxxxxxx) as subq_1
      inner join students as ref_5
            inner join students as ref_6
            on (ref_6.student_id is not NULL)
          inner join (select  
                (select ttt from students3)
                   as c0, 
                ref_7.ttt as c1, 
                ref_7.student_id4 as c2, 
                ref_7.student_id4 as c3, 
                ref_7.ttt as c4, 
                ref_7.student_id4 as c5, 
                ref_7.xxxxxxxx as c6, 
                ref_7.xxxxxxxx as c7, 
                64 as c8, 
                ref_7.xxxxxxxx as c9, 
                ref_7.ttt as c10, 
                ref_7.xxxxxxxx as c11, 
                ref_7.ttt as c12, 
                ref_7.student_id4 as c13
              from 
                students3 as ref_7
              where ref_7.student_id4 ^
-- 1645933681
 ref_7.ttt) as subq_2
          on (ref_6.student_id is not NULL)
        right join (select  
              ref_9.ttt as c0, 
              ref_11.student_id as c1, 
              ref_10.student_id4 as c2, 
              ref_9.xxxxxxxx as c3, 
              ref_11.student_id as c4, 
              ref_9.student_id4 as c5, 
              15 as c6, 
              ref_9.student_id4 as c7, 
              ref_10.ttt as c8, 
              ref_11.student_id2 as c9
            from 
              students as ref_8
                  left join students3 as ref_9
                  on (null ^
-- 427355115
 ref_9.xxxxxxxx)
                right join students3 as ref_10
                  right join students as ref_11
                  on ((select xxxxxxxx from students3)
                         XOR
-- 1983228458
 ref_11.student_id)
                on (ref_10.xxxxxxxx >=
-- 1277849958
 ref_9.ttt)
            where ref_10.ttt &&
-- 1330573317
 ref_11.student_id2) as subq_3
        on (subq_3.c1 /
-- 653468858
 ref_6.student_id2)
      on (subq_1.c3 ^
-- 427355115
 (select xxxxxxxx from students3)
            )
    on (subq_0.c0 = ref_5.student_id )
where VALUES
-- 761267672
(
    subq_2.c10) <=
-- 559412924
 subq_3.c8