select  
  CHARACTER_LENGTH
-- 377852861
(
    subq_1.c15) as c0, 
  subq_0.c4 as c1
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id2 as c4
          from 
            students as ref_0
          where (ref_0.student_id is not NULL) 
            or ((1<>1))) as subq_0
      left join students3 as ref_1
          right join students3 as ref_2
            right join students as ref_3
            on (ref_2.student_id4 = ref_3.student_id )
          on (ref_3.student_id3 is NULL)
        right join (select  
              ref_4.student_id2 as c0, 
              ref_4.student_id2 as c1, 
              ref_4.student_id2 as c2, 
              44 as c3, 
              ref_4.student_id as c4, 
              ref_4.student_id as c5, 
              (select xxxxxxxx from students3)
                 as c6, 
              ref_4.student_id3 as c7, 
              ref_4.student_id3 as c8, 
              ref_4.student_id as c9, 
              ref_4.student_id2 as c10, 
              ref_4.student_id as c11, 
              ref_4.student_id as c12, 
              ref_4.student_id3 as c13, 
              ref_4.student_id2 as c14, 
              ref_4.student_id3 as c15, 
              29 as c16, 
              ref_4.student_id3 as c17, 
              ref_4.student_id2 as c18, 
              ref_4.student_id as c19, 
              ref_4.student_id3 as c20, 
              (select xxxxxxxx from students3)
                 as c21, 
              ref_4.student_id3 as c22, 
              ref_4.student_id as c23
            from 
              students as ref_4
            where (((1<>1)) 
                and ((ref_4.student_id3 is not NULL) 
                  and ((select ttt from students3)
                       AND
-- 486083200
 (select ttt from students3)
                      ))) 
              and (ref_4.student_id3 LIKE
-- 561115944
 null)) as subq_1
        on (((1<>1)) 
            and (subq_1.c6 OR
-- 412097364
 ref_1.ttt))
      on (ref_1.ttt >=
-- 666164020
 ref_2.xxxxxxxx)
    right join (select  
          ref_10.student_id4 as c0, 
          ref_6.student_id4 as c1, 
          ref_6.student_id4 as c2, 
          ref_5.student_id as c3, 
          ref_5.student_id as c4, 
          ref_5.student_id as c5, 
          ref_5.student_id as c6, 
          coalesce(ref_8.ttt,
            ref_6.ttt) as c7, 
          ref_6.student_id4 as c8
        from 
          students as ref_5
                  left join students3 as ref_6
                  on (ref_6.ttt =
-- 1068812584
 ref_5.student_id2)
                left join students as ref_7
                on (ref_5.student_id2 = ref_7.student_id )
              right join students3 as ref_8
              on (ref_6.xxxxxxxx XOR
-- 610090555
 ref_8.ttt)
            inner join students3 as ref_9
              inner join students3 as ref_10
              on (ref_9.xxxxxxxx <>
-- 863465660
 ref_10.xxxxxxxx)
            on (ref_10.ttt *
-- 900455021
 ref_8.ttt)
        where (ref_10.student_id4 is NULL) 
          or ((ref_9.xxxxxxxx LIKE
-- 1704783593
 ref_10.ttt) 
            and (ref_6.xxxxxxxx |
-- 1034924874
 ref_10.ttt))) as subq_2
    on (ref_2.ttt *
-- 637594307
 subq_1.c15)
where (VALUES
-- 1979120180
(
      subq_2.c7) |
-- 1034924874
 ref_2.ttt) 
  or (97 *
-- 1360357987
 ref_2.ttt)