select  
  ref_0.student_id3 as c0, 
  ref_5.student_id as c1
from 
  students as ref_0
      right join (select  
            (select xxxxxxxx from students3)
               as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_1.ttt as c2, 
            ref_2.student_id2 as c3, 
            ref_3.student_id4 as c4
          from 
            students3 as ref_1
                right join students as ref_2
                on (ref_1.student_id4 = ref_2.student_id )
              inner join students3 as ref_3
              on (ref_3.ttt is not NULL)
          where ((((ref_3.xxxxxxxx is NULL) 
                  and (ref_3.xxxxxxxx XOR
-- 239868731
 ref_1.xxxxxxxx)) 
                or (ref_3.ttt XOR
-- 749156109
 ref_3.xxxxxxxx)) 
              or ((1=1))) 
            and ((1<>1))) as subq_0
      on (subq_0.c0 is NULL)
    left join (select  
            ref_4.student_id2 as c0
          from 
            students as ref_4
          where ((ref_4.student_id2 ^
-- 1523244070
 ref_4.student_id2) 
              or ((select xxxxxxxx from students3)
                   =
-- 1227977990
 ref_4.student_id2)) 
            and (((1=1)) 
              or ((select xxxxxxxx from students3)
                   XOR
-- 89495988
 ref_4.student_id3))) as subq_1
      left join students as ref_5
        inner join (select  
                ref_6.ttt as c0, 
                ref_6.xxxxxxxx as c1
              from 
                students3 as ref_6
              where (1=1)) as subq_2
          right join students3 as ref_7
          on ((subq_2.c0 >=
-- 94509689
 ref_7.student_id4) 
              or (ref_7.ttt ^
-- 613890976
 subq_2.c0))
        on (subq_2.c1 is NULL)
      on (subq_1.c0 is not NULL)
    on (ref_0.student_id2 = ref_7.student_id4 )
where (case when (ref_7.xxxxxxxx &
-- 758733727
 subq_0.c4) 
        or (subq_0.c0 !=
-- 1727679954
 VALUES
-- 1237476617
(
            subq_0.c2)) then ref_5.student_id3 else ref_5.student_id3 end
       ||
-- 16980204
 subq_0.c4) 
  and ((ref_5.student_id3 %
-- 216028296
 ref_7.student_id4) 
    and ((ref_0.student_id3 |
-- 1432958781
 subq_0.c1) 
      or (ref_5.student_id <=
-- 655441642
 ref_7.xxxxxxxx)))