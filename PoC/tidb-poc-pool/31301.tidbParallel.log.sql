select  
  ref_5.ttt as c0, 
  subq_0.c3 as c1, 
  (select xxxxxxxx from students3)
     as c2, 
  subq_1.c10 as c3, 
  case when subq_1.c8 ||
-- 887648292
 subq_0.c0 then ref_5.ttt else ref_5.ttt end
     as c4, 
  subq_0.c0 as c5
from 
  (select  
            ref_1.student_id as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.ttt as c2, 
            ref_1.student_id2 as c3
          from 
            students3 as ref_0
              inner join students as ref_1
              on (ref_0.student_id4 /
-- 607438234
 (select ttt from students3)
                    )
          where (((ref_1.student_id3 OR
-- 237663536
 ref_1.student_id3) 
                or (ref_0.ttt MOD
-- 629311074
 ref_1.student_id)) 
              and (28 OR
-- 1894521499
 ref_0.ttt)) 
            or (ref_0.ttt /
-- 2009073821
 ref_0.ttt)) as subq_0
      left join students3 as ref_2
          left join students as ref_3
          on (ref_3.student_id3 is not NULL)
        inner join (select  
                ref_4.student_id2 as c0, 
                ref_4.student_id2 as c1, 
                ref_4.student_id3 as c2, 
                ref_4.student_id2 as c3, 
                ref_4.student_id2 as c4, 
                ref_4.student_id as c5, 
                (select student_id4 from students3)
                   as c6, 
                ref_4.student_id3 as c7, 
                3 as c8, 
                (select xxxxxxxx from students3)
                   as c9, 
                ref_4.student_id as c10, 
                ref_4.student_id as c11, 
                ref_4.student_id2 as c12
              from 
                students as ref_4
              where ref_4.student_id is not NULL) as subq_1
          right join students3 as ref_5
            inner join students as ref_6
            on ((select student_id4 from students3)
                   |
-- 200878597
 null)
          on (subq_1.c7 |
-- 200878597
 subq_1.c9)
        on (ref_5.xxxxxxxx %
-- 1448060565
 null)
      on (subq_0.c3 = ref_5.student_id4 )
    left join (select  
          ref_7.student_id4 as c0, 
          ref_9.student_id3 as c1, 
          ref_9.student_id as c2, 
          ref_7.ttt as c3, 
          ref_9.student_id as c4, 
          ref_9.student_id3 as c5, 
          ref_9.student_id2 as c6
        from 
          students3 as ref_7
              inner join students3 as ref_8
              on (ref_7.student_id4 = ref_8.student_id4 )
            right join students as ref_9
            on ((ref_9.student_id >=
-- 1629099586
 ref_7.xxxxxxxx) 
                or (ref_7.xxxxxxxx =
-- 833050679
 ref_7.xxxxxxxx))
        where (ref_8.ttt !=
-- 591765190
 ref_8.student_id4) 
          and (ref_7.ttt XOR
-- 95344105
 (select student_id from students)
              )) as subq_2
    on ((1=1))
where (((EXISTS (
        select  
            ref_6.student_id2 as c0, 
            ref_10.student_id4 as c1
          from 
            students3 as ref_10
          where ((ref_2.ttt is NULL) 
              or (ref_2.ttt XOR
-- 1739909837
 ref_10.xxxxxxxx)) 
            and ((1<>1)))) 
      and (ref_2.xxxxxxxx <>
-- 967851889
 ref_2.ttt)) 
    and (subq_2.c1 ^
-- 842866961
 subq_0.c0)) 
  or (VALUES
-- 1995174898
(
      ref_5.ttt) LIKE
-- 406443077
 subq_1.c9)