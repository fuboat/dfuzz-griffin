select  
  ref_3.student_id as c0, 
  ref_3.student_id2 as c1, 
  case when ref_1.xxxxxxxx LIKE
-- 1953044687
 ref_3.student_id2 then coalesce(ref_2.student_id3,
      ref_2.student_id2) else coalesce(ref_2.student_id3,
      ref_2.student_id2) end
     as c2, 
  ref_2.student_id as c3, 
  subq_0.c1 as c4, 
  subq_1.c0 as c5, 
  case when (EXISTS (
        select  
            subq_0.c0 as c0, 
            subq_1.c0 as c1, 
            ref_1.ttt as c2
          from 
            students as ref_9
              right join students3 as ref_10
              on ((null ^
-- 499684410
 ref_2.student_id3) 
                  or ((1<>1)))
          where ref_1.ttt LIKE
-- 682048425
 ref_10.ttt)) 
      or ((1<>1)) then coalesce(subq_1.c0,
      ref_1.student_id4) else coalesce(subq_1.c0,
      ref_1.student_id4) end
     as c6, 
  ref_1.student_id4 as c7, 
  93 as c8, 
  ref_3.student_id3 as c9, 
  ref_3.student_id2 as c10
from 
  (select  
            ref_0.student_id4 as c0, 
            7 as c1
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx ^
-- 1187070491
 ref_0.ttt) as subq_0
      inner join students3 as ref_1
        inner join students as ref_2
          left join students as ref_3
          on (ref_2.student_id3 = ref_3.student_id )
        on (ref_2.student_id <=
-- 1491567528
 ref_1.xxxxxxxx)
      on (((ref_1.ttt <=
-- 1016536753
 subq_0.c1) 
            and (ref_2.student_id3 LIKE
-- 795959058
 ref_1.ttt)) 
          or (ref_1.xxxxxxxx AND
-- 268323726
 ref_1.ttt))
    right join (select  
          ref_6.student_id4 as c0
        from 
          students3 as ref_4
            left join students as ref_5
              left join students3 as ref_6
                left join students as ref_7
                  left join students as ref_8
                  on ((1=1))
                on (ref_6.xxxxxxxx *
-- 935871402
 ref_6.ttt)
              on (ref_8.student_id2 OR
-- 1368676368
 ref_8.student_id)
            on (ref_4.xxxxxxxx = ref_6.xxxxxxxx )
        where ref_8.student_id2 ^
-- 78432299
 ref_4.xxxxxxxx) as subq_1
    on (((1<>1)) 
        and (null <
-- 166784600
 ref_1.xxxxxxxx))
where ((VALUES
-- 110826703
(
        ref_1.ttt) *
-- 79854224
 ref_1.xxxxxxxx) 
    or ((ref_1.ttt <
-- 1653567869
 ref_1.ttt) 
      and ((((select ttt from students3)
               >=
-- 667495910
 ref_1.xxxxxxxx) 
          or ((ref_1.xxxxxxxx is NULL) 
            or (ref_1.xxxxxxxx =
-- 1406067367
 ref_1.xxxxxxxx))) 
        and (subq_0.c0 %
-- 2115393921
 ref_1.xxxxxxxx)))) 
  or (ref_3.student_id2 &&
-- 877863828
 nullif(TIMEDIFF
-- 368370984
(
        ref_1.ttt,
        ref_3.student_id3),
      ref_1.ttt))