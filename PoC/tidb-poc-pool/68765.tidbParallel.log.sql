select  
  subq_1.c0 as c0, 
  subq_2.c9 as c1
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
        where null OR
-- 1187284596
 null) as subq_0
    left join (select  
            ref_1.ttt as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_1.xxxxxxxx as c2
          from 
            students3 as ref_1
          where EXISTS (
            select  
                ref_1.student_id4 as c0
              from 
                students3 as ref_2
              where (ref_1.student_id4 *
-- 706345994
 ref_2.ttt) 
                and ((1<>1)))) as subq_1
      left join (select  
            ref_3.student_id2 as c0, 
            ref_4.student_id as c1, 
            ref_3.student_id3 as c2, 
            ref_3.student_id2 as c3, 
            ref_4.student_id3 as c4, 
            ref_3.student_id3 as c5, 
            ref_5.xxxxxxxx as c6, 
            ref_4.student_id as c7, 
            ref_4.student_id as c8, 
            ref_4.student_id2 as c9, 
            ref_4.student_id3 as c10
          from 
            students as ref_3
              right join students as ref_4
                inner join students3 as ref_5
                on (((((1<>1)) 
                        or (ref_5.xxxxxxxx !=
-- 1261732794
 ref_5.xxxxxxxx)) 
                      or (ref_4.student_id2 XOR
-- 109672009
 ref_5.xxxxxxxx)) 
                    and (ref_5.student_id4 OR
-- 919051904
 ref_4.student_id3))
              on (ref_3.student_id2 = ref_5.student_id4 )
          where ref_5.ttt <=
-- 700859594
 ref_5.ttt) as subq_2
      on (subq_2.c8 >=
-- 1513785815
 subq_1.c2)
    on ((1=1))
where (MAKEDATE
-- 2117662732
(
      subq_1.c2,
      atan
-- 972971927
(
        case when subq_0.c0 is NULL then subq_1.c0 else subq_1.c0 end
          ,
        81)) !=
-- 1038455193
 VALUES
-- 1046759670
(
      subq_1.c0)) 
  or (subq_1.c0 *
-- 8308457
 subq_1.c1)