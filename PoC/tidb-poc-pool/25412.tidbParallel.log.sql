select  
  ref_2.student_id2 as c0, 
  case when ref_3.ttt /
-- 1476153275
 ref_3.student_id4 then ref_3.student_id4 else ref_3.student_id4 end
     as c1, 
  JSON_OBJECT
-- 1781459970
(
    subq_0.c3,
    ref_2.student_id2) as c2, 
  ref_3.ttt as c3, 
  ref_2.student_id3 as c4, 
  subq_0.c3 as c5, 
  CONCAT
-- 1047196295
(
    subq_0.c0) as c6, 
  case when subq_2.c0 ||
-- 1388803074
 ref_2.student_id then ref_6.student_id else ref_6.student_id end
     as c7
from 
  (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.student_id4 as c2, 
          ref_0.xxxxxxxx as c3
        from 
          students3 as ref_0
        where (ref_0.student_id4 ^
-- 1388391521
 ref_0.ttt) 
          and (ref_0.xxxxxxxx ||
-- 406011017
 ref_0.student_id4)) as subq_0
    left join (select  
            ref_1.student_id as c0
          from 
            students as ref_1
          where ref_1.student_id is not NULL) as subq_1
      inner join students as ref_2
            left join students3 as ref_3
                left join students as ref_4
                on (ref_3.xxxxxxxx OR
-- 873524566
 ref_3.ttt)
              left join students as ref_5
              on (ref_3.xxxxxxxx AND
-- 1974806403
 ref_5.student_id2)
            on (ref_5.student_id3 is NULL)
          right join students as ref_6
          on (ref_4.student_id3 = ref_6.student_id )
        inner join (select  
              91 as c0
            from 
              students3 as ref_7
            where ref_7.xxxxxxxx !=
-- 1315634022
 ref_7.xxxxxxxx) as subq_2
        on (ref_6.student_id = subq_2.c0 )
      on (ref_3.ttt AND
-- 425245975
 ref_2.student_id3)
    on (subq_0.c2 = ref_4.student_id )
where ref_3.ttt MOD
-- 1866000081
 VALUES
-- 761267672
(
    ref_3.ttt)