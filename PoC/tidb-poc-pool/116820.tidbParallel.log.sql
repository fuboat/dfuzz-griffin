select  
  ref_0.student_id3 as c0, 
  case when ref_1.student_id4 is not NULL then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
     as c1, 
  ref_1.ttt as c2, 
  ref_5.student_id3 as c3, 
  subq_1.c10 as c4, 
  nullif(ref_5.student_id,
    ref_2.student_id4) as c5, 
  ref_1.ttt as c6, 
  ref_1.xxxxxxxx as c7, 
  ref_0.student_id3 as c8, 
  JSON_EXTRACT
-- 525551903
(
    subq_0.c3,
    ref_1.xxxxxxxx) as c9, 
  ref_0.student_id2 as c10, 
  ref_1.ttt as c11, 
  ref_4.student_id3 as c12, 
  ref_3.student_id3 as c13, 
  coalesce(ADDTIME
-- 350873255
(
      subq_0.c6,
      null),
    ref_2.xxxxxxxx) as c14, 
  case when ref_2.xxxxxxxx !=
-- 1453801203
 ref_0.student_id3 then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
     as c15, 
  ref_4.student_id as c16
from 
  students as ref_0
          inner join students3 as ref_1
          on (ref_0.student_id XOR
-- 2038453666
 ref_1.xxxxxxxx)
        left join students3 as ref_2
              inner join students as ref_3
              on (ref_3.student_id MOD
-- 1031338553
 ref_2.ttt)
            inner join students as ref_4
            on ((select xxxxxxxx from students3)
                   is not NULL)
          right join students as ref_5
          on (ref_2.xxxxxxxx XOR
-- 2001571236
 ref_2.xxxxxxxx)
        on ((1<>1))
      inner join (select  
            ref_6.student_id2 as c0, 
            ref_6.student_id2 as c1, 
            ref_6.student_id3 as c2, 
            ref_6.student_id as c3, 
            ref_6.student_id as c4, 
            ref_6.student_id as c5, 
            ref_6.student_id3 as c6
          from 
            students as ref_6
          where (select ttt from students3)
               >
-- 1368047690
 null) as subq_0
      on (TIMEDIFF
-- 1249006368
(
            ref_0.student_id3,
            ref_1.ttt) OR
-- 248573965
 VALUES
-- 1168109159
(
            ref_1.ttt))
    inner join (select  
          ref_7.student_id as c0, 
          ref_7.student_id3 as c1, 
          ref_7.student_id3 as c2, 
          ref_7.student_id2 as c3, 
          ref_7.student_id3 as c4, 
          75 as c5, 
          ref_7.student_id3 as c6, 
          ref_7.student_id as c7, 
          ref_7.student_id as c8, 
          ref_7.student_id2 as c9, 
          ref_7.student_id as c10, 
          ref_7.student_id as c11, 
          ref_7.student_id as c12, 
          ref_7.student_id2 as c13, 
          ref_7.student_id as c14
        from 
          students as ref_7
        where EXISTS (
          select  
              86 as c0
            from 
              students3 as ref_8
                left join students as ref_9
                on ((select xxxxxxxx from students3)
                       |
-- 898581402
 ref_9.student_id3)
            where ref_9.student_id2 OR
-- 1817367798
 ref_8.xxxxxxxx)) as subq_1
    on ((ref_1.ttt XOR
-- 1913338638
 ref_1.xxxxxxxx) 
        or (subq_1.c14 OR
-- 1671124114
 ref_3.student_id))
where ref_4.student_id3 is NULL