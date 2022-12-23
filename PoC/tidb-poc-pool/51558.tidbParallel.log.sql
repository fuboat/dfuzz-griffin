select  
  ref_2.student_id3 as c0, 
  ref_1.student_id4 as c1, 
  ref_5.xxxxxxxx as c2, 
  ref_3.xxxxxxxx as c3, 
  ref_1.student_id4 as c4, 
  case when ref_1.ttt MOD
-- 1570051199
 nullif(subq_1.c0,
        subq_1.c0) then subq_1.c0 else subq_1.c0 end
     as c5, 
  ref_1.student_id4 as c6, 
  subq_0.c6 as c7, 
  ref_2.student_id3 as c8
from 
  (select  
          (select xxxxxxxx from students3)
             as c0, 
          (select student_id2 from students)
             as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id3 as c6, 
          JSON_MERGE_PATCH
-- 258320216
(
            null,
            null) as c7, 
          ref_0.student_id3 as c8
        from 
          students as ref_0
        where (1<>1)) as subq_0
    right join students3 as ref_1
          left join students as ref_2
          on ((ref_2.student_id3 >
-- 1535671729
 ref_1.xxxxxxxx) 
              or ((ref_1.ttt ^
-- 1285159692
 (select xxxxxxxx from students3)
                    ) 
                or ((1=1))))
        inner join students3 as ref_3
        on (ref_1.ttt %
-- 261022407
 ref_2.student_id2)
      inner join students3 as ref_4
        inner join students3 as ref_5
          right join (select  
                ref_6.xxxxxxxx as c0
              from 
                students3 as ref_6
                  inner join students as ref_7
                  on (((ref_6.ttt =
-- 572021520
 ref_6.xxxxxxxx) 
                        or ((1<>1))) 
                      and (49 is NULL))
              where ref_6.xxxxxxxx %
-- 1694132185
 ref_7.student_id2) as subq_1
          on ((1=1))
        on (ref_5.ttt XOR
-- 737351842
 ref_5.xxxxxxxx)
      on (ref_3.student_id4 |
-- 629096910
 (select ttt from students3)
            )
    on (ref_4.xxxxxxxx MOD
-- 1132684699
 subq_0.c2)
where case when case when (1=1) then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
         MOD
-- 1132684699
 ref_2.student_id2 then 20 else 20 end
     AND
-- 677860580
 case when VALUES
-- 418877124
(
        ref_4.student_id4) <=
-- 361874207
 ref_3.ttt then subq_0.c0 else subq_0.c0 end
    